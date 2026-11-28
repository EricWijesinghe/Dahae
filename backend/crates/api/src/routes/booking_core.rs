// Copyright (c) 2026 Eric Wijesinghe. All rights reserved.
// SPDX-License-Identifier: LicenseRef-Proprietary

//! Booking rules shared by pay-now (bookings.rs) and checkout intents (checkouts.rs):
//! request validation, server-side pricing, the paid-booking insert, and the deposit
//! and balance steps. Nothing there decides money; callers own the transaction.
//! Also the one job completion (`complete_job`) behind the owner's and the team member's handler.

use super::{
    audit,
    bookings::BookingRow,
    catalog::{load_peak_config, load_service},
    chat, growth, partner_jobs, uploads,
};
use crate::{
    auth::Customer,
    crypto,
    error::{ApiError, ApiResult},
    quality::check_offer_gate,
    realtime::{Recipient, deliver, enqueue, notify},
    safety::take_entry,
    schedule::{lock_schedule, schedule_clash},
    state::AppState,
    util::{LOCAL_TODAY, best_effort, local_today, local_today_at, lock_and_count_slot, own_uploads, sanitize_notes},
};
use axum::{Json, extract::State};
use chrono::{DateTime, NaiveDate, Utc};
use domain::{
    Won,
    booking::BookingStatus,
    catalog::{Pricing, Service},
    coupon::Coupon,
    growth::{apply_welcome, welcome_applies},
    partner::{payout, payout_date},
    pricing::{PriceBreakdown, price_booking_with},
    quote::QuoteAnswers,
    schedule::{check_capacity, check_date, check_slot},
};
use serde::{Deserialize, Serialize};
use serde_json::{Value, json};
use sqlx::{PgConnection, PgPool};
use uuid::Uuid;

/// A booking request without any payment details.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct BookingBody {
    pub service_code: String,
    pub unit_index: Option<usize>,
    /// Counts services: one count per option, in catalogue order. Empty for every other service.
    #[serde(default)]
    pub counts: Vec<u8>,
    pub address_id: Uuid,
    pub visit_date: NaiveDate,
    pub start_hour: u8,
    pub coupon_id: Option<Uuid>,
    pub answers: Option<QuoteAnswers>,
    #[serde(default)]
    pub visit_notes: Value,
    /// Per-booking household override; absent means "copy the address profile".
    #[serde(default)]
    pub household: Option<Value>,
}

/// Request facts that do not depend on payment: catalogue entry, address snapshot, notes.
pub struct Prepared {
    pub service: Service,
    pub district_code: String,
    pub snapshot: Value,
    pub notes: Value,
    pub household: Value,
}

#[derive(sqlx::FromRow)]
struct AddressSnap {
    kind: String,
    label: String,
    road_address: String,
    detail: String,
    district_code: String,
    size_pyeong: i16,
    household: Value,
}

/// Validates the household payload and returns its stored (trimmed) form.
pub fn checked_household(v: &Value) -> ApiResult<Value> {
    let h: domain::household::Household = serde_json::from_value(v.clone()).map_err(|_| ApiError::BadRequest("invalid_household"))?;
    let h = h.validated().map_err(ApiError::BadRequest)?;
    serde_json::to_value(h).map_err(|e| ApiError::Internal(e.to_string()))
}

/// Validates the request against the catalogue, the customer's address and the calendar.
pub async fn prepare(db: &PgPool, user: Uuid, b: &BookingBody) -> ApiResult<Prepared> {
    let service = load_service(db, &b.service_code).await?;
    let addr: AddressSnap = sqlx::query_as(
        "SELECT kind, label, road_address, detail, district_code, size_pyeong, household FROM addresses WHERE id = $1 AND user_id = $2 AND deleted_at IS NULL",
    )
    .bind(b.address_id)
    .bind(user)
    .fetch_optional(db)
    .await?
    .ok_or(ApiError::BadRequest("address_required"))?;
    service.check_address_size(addr.size_pyeong as u16)?;
    check_date(local_today(), b.visit_date)?;
    check_slot(service.is_quote(), b.start_hour)?;
    let snapshot = json!({ "kind": addr.kind, "label": addr.label, "road_address": addr.road_address, "detail": addr.detail, "district_code": addr.district_code, "size_pyeong": addr.size_pyeong });
    let notes = if b.visit_notes.is_null() {
        json!({})
    } else {
        sanitize_notes(&b.visit_notes).ok_or(ApiError::BadRequest("invalid_notes"))?
    };
    let household = match &b.household {
        Some(h) => checked_household(h)?,
        None => addr.household,
    };
    Ok(Prepared {
        service,
        district_code: addr.district_code,
        snapshot,
        notes,
        household,
    })
}

/// Loads a coupon owned by the customer; `lock` holds the row until the transaction ends.
pub async fn load_coupon(conn: &mut PgConnection, user: Uuid, id: Uuid, lock: bool) -> ApiResult<Coupon> {
    type Row = (i64, Option<String>, DateTime<Utc>, DateTime<Utc>, Option<Uuid>);
    let lock_sql = if lock { " FOR UPDATE" } else { "" };
    let row: Option<Row> = sqlx::query_as(&format!(
        "SELECT amount, service_code, issued_at, expires_at, used_booking_id FROM coupons WHERE id = $1 AND user_id = $2{lock_sql}"
    ))
    .bind(id)
    .bind(user)
    .fetch_optional(&mut *conn)
    .await?;
    let (amount, service_code, issued_at, expires_at, used) = row.ok_or(ApiError::NotFound)?;
    Ok(Coupon {
        amount: Won(amount),
        service_code,
        issued_at,
        expires_at,
        used: used.is_some(),
    })
}

/// Peak surcharge rate for a fixed or subscription visit at `date` and `start_hour` (in the install's time zone).
/// Zero when the owner has turned peak off for these visits; quotes apply peak on their own path.
pub async fn fixed_peak_bps(db: impl sqlx::PgExecutor<'_>, date: NaiveDate, start_hour: u8) -> ApiResult<i64> {
    let config = load_peak_config(db).await?;
    if !config.apply_to_fixed {
        return Ok(0);
    }
    let start = domain::peak::slot_to_utc(&crate::util::install_tz(), date, u32::from(start_hour)).ok_or(ApiError::BadRequest("invalid_slot"))?;
    Ok(domain::peak::peak_surcharge_in(&config, start, &crate::util::install_tz()).bps)
}

/// Server-side price for the chosen unit, optional coupon, and the first-booking welcome offer.
pub async fn price_for(conn: &mut PgConnection, user: Uuid, prep: &Prepared, b: &BookingBody, lock: bool) -> ApiResult<PriceBreakdown> {
    let coupon = match b.coupon_id {
        Some(id) => Some(load_coupon(conn, user, id, lock).await?),
        None => None,
    };
    let peak = fixed_peak_bps(&mut *conn, b.visit_date, b.start_hour).await?;
    let price = price_booking_with(&prep.service, b.unit_index, &b.counts, coupon.as_ref(), peak, Utc::now())?;
    let offer = growth::load_welcome(conn).await?;
    if !offer.enabled || coupon.is_some() {
        return Ok(price);
    }
    // Per-customer lock held to commit: two first bookings at once can't both get the welcome price.
    sqlx::query("SELECT pg_advisory_xact_lock(hashtext($1))")
        .bind(format!("welcome-user:{user}"))
        .execute(&mut *conn)
        .await?;
    let prior: i64 = sqlx::query_scalar("SELECT count(*) FROM bookings WHERE user_id = $1")
        .bind(user)
        .fetch_one(&mut *conn)
        .await?;
    if !welcome_applies(&offer, prior, false) {
        return Ok(price);
    }
    Ok(apply_welcome(price, &offer))
}

/// The total the customer was shown, when the app sent one: the server's price must still be it,
/// else 409 `price_changed` before anything is charged (old apps send none).
pub fn check_expected_total(expected: Option<i64>, price: &PriceBreakdown) -> ApiResult<()> {
    match expected {
        Some(shown) if shown != price.total.0 => Err(ApiError::Conflict("price_changed")),
        _ => Ok(()),
    }
}

/// POST /bookings/price: what pay-now and a checkout would charge for this request right now.
#[derive(Serialize)]
pub struct PricePreview {
    /// Catalogue price plus `peak_surcharge`, before discounts.
    list_price: i64,
    peak_surcharge: i64,
    multi_discount: i64,
    /// The coupon's discount, or the first-booking offer when `welcome`.
    discount: i64,
    welcome: bool,
    /// Charged before points; send it back as `expected_total` when paying.
    total: i64,
}

/// Same rules as pay-now (`price_for`), read-only: nothing is held, stored or charged.
pub async fn price_preview(State(s): State<AppState>, Customer(a): Customer, Json(body): Json<BookingBody>) -> ApiResult<Json<PricePreview>> {
    let prep = prepare(&s.db, a.id, &body).await?;
    if prep.service.is_quote() {
        return Err(ApiError::BadRequest("quote_not_payable"));
    }
    let mut tx = s.db.begin().await?;
    let price = price_for(&mut tx, a.id, &prep, &body, false).await?;
    tx.rollback().await?;
    let base = price_booking_with(&prep.service, body.unit_index, &body.counts, None, 0, Utc::now())?;
    Ok(Json(PricePreview {
        list_price: price.list_price.0,
        peak_surcharge: price.list_price.0 - base.list_price.0,
        multi_discount: price.multi_discount.0,
        discount: price.discount.0,
        welcome: body.coupon_id.is_none() && price.discount.0 > 0,
        total: price.total.0,
    }))
}

/// Takes the per-slot lock for the rest of the transaction and fails when the slot is full.
pub async fn lock_slot(conn: &mut PgConnection, date: NaiveDate, hour: u8, except: Option<Uuid>) -> ApiResult<()> {
    let (used, cap) = lock_and_count_slot(conn, date, hour, except).await?;
    Ok(check_capacity(used, cap)?)
}

pub async fn next_number(conn: &mut PgConnection) -> ApiResult<String> {
    let number: String = sqlx::query_scalar(&format!(
        "SELECT 'BK' || to_char({LOCAL_TODAY}, 'YYMM') || '-' || lpad(nextval('booking_number_seq')::text, 5, '0')"
    ))
    .fetch_one(&mut *conn)
    .await?;
    Ok(number)
}

/// Inserts a confirmed booking whose full price is paid, and marks its coupon used.
/// Returns the booking number.
/// The entry code is encrypted with `key` and never stored in `visit_notes`.
pub async fn insert_paid(
    conn: &mut PgConnection,
    key: &[u8; 32],
    id: Uuid,
    user: Uuid,
    prep: &Prepared,
    b: &BookingBody,
    price: &PriceBreakdown,
) -> ApiResult<String> {
    let number = next_number(&mut *conn).await?;
    let mut notes = prep.notes.clone();
    let access_code = take_entry(&mut notes).map(|code| crypto::encrypt(key, crypto::aad::ACCESS_CODE, &code));
    let unit_counts = stored_counts(&prep.service, b)?;
    sqlx::query(
        "INSERT INTO bookings (id, number, user_id, service_code, unit_index, address, district_code, visit_date, start_hour, minutes, status, list_price, discount, paid_amount, coupon_id, visit_notes, access_code_enc, household, unit_counts)
         VALUES ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,1,$11,$12,$13,$14,$15,$16,$17,$18)",
    )
    .bind(id)
    .bind(&number)
    .bind(user)
    .bind(&prep.service.code)
    .bind(b.unit_index.map(|u| u as i16))
    .bind(&prep.snapshot)
    .bind(&prep.district_code)
    .bind(b.visit_date)
    .bind(i16::from(b.start_hour))
    .bind(price.minutes as i32)
    .bind(price.list_price.0)
    .bind(price.total_discount().0)
    .bind(price.total.0)
    .bind(b.coupon_id)
    .bind(&notes)
    .bind(access_code)
    .bind(&prep.household)
    .bind(unit_counts)
    .execute(&mut *conn)
    .await?;
    if let Some(cid) = b.coupon_id {
        sqlx::query("UPDATE coupons SET used_booking_id = $2 WHERE id = $1")
            .bind(cid)
            .bind(id)
            .execute(&mut *conn)
            .await?;
    }
    Ok(number)
}

/// The per-option counts to store: only counts services keep them (legacy `unit_index` is read as one item).
pub fn stored_counts(service: &Service, b: &BookingBody) -> ApiResult<Option<Vec<i16>>> {
    if !matches!(service.pricing, Pricing::Counts { .. }) {
        return Ok(None);
    }
    let counts = service.counts_for(b.unit_index, &b.counts)?;
    Ok(Some(counts.into_iter().map(i16::from).collect()))
}

/// Counts read from a stored row (null means none). A value that does not fit a u8 becomes u8::MAX,
/// which pricing then rejects, rather than being dropped.
pub fn counts_from_row(stored: Option<Vec<i16>>) -> Vec<u8> {
    stored.unwrap_or_default().into_iter().map(|c| u8::try_from(c).unwrap_or(u8::MAX)).collect()
}

/// Records a successful charge or payment in `currency` (ISO 4217). `idem` must be unique per payment. `live`: it
/// moved real money (not test keys or dev mode), which locks the install's country.
#[allow(clippy::too_many_arguments)]
pub async fn record_payment(
    conn: &mut PgConnection,
    live: bool,
    booking: Uuid,
    amount: i64,
    kind: &str,
    provider: &str,
    currency: &str,
    tx_id: &str,
    idem: &str,
) -> ApiResult<()> {
    sqlx::query(
        "INSERT INTO payments (booking_id, amount, kind, status, provider, provider_tx_id, idempotency_key, currency) VALUES ($1,$2,$3,'paid',$4,$5,$6,$7)",
    )
    .bind(booking)
    .bind(amount)
    .bind(kind)
    .bind(provider)
    .bind(tx_id)
    .bind(idem)
    .bind(currency)
    .execute(&mut *conn)
    .await?;
    super::setup::install::lock_on_payment(conn, live).await
}

/// The quote card the customer tapped to pay its deposit: all three fields, or none (apps before v1.4).
#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize, Deserialize)]
pub struct SeenQuote {
    pub expected_deposit: Option<i64>,
    pub expected_final_price: Option<i64>,
    pub expected_quote_message_id: Option<Uuid>,
}

impl SeenQuote {
    /// All or nothing: a partial card binding is a client bug, not an old client.
    pub fn validate(&self) -> ApiResult<()> {
        let given = [
            self.expected_deposit.is_some(),
            self.expected_final_price.is_some(),
            self.expected_quote_message_id.is_some(),
        ];
        if given.iter().all(|g| *g) || given.iter().all(|g| !*g) {
            Ok(())
        } else {
            Err(ApiError::BadRequest("invalid_request"))
        }
    }
}

/// Locks the booking row and checks the card the customer tapped is still the current quote: same
/// deposit, same price, and no newer quote message (e.g. another pro at the same price). A mismatch
/// is 409 `price_changed` with the current values. Returns the locked current card. Outside a
/// transaction (checkout create) the lock ends with the statement; the settle path re-runs it in one.
pub async fn check_seen_quote(conn: &mut PgConnection, id: Uuid, seen: &SeenQuote) -> ApiResult<SeenQuote> {
    let (deposit, final_price): (Option<i64>, Option<i64>) = sqlx::query_as("SELECT deposit, final_price FROM bookings WHERE id = $1 FOR UPDATE")
        .bind(id)
        .fetch_one(&mut *conn)
        .await?;
    let latest: Option<Uuid> = sqlx::query_scalar(
        "SELECT m.id FROM chat_messages m JOIN chat_threads t ON t.id = m.thread_id
         WHERE t.booking_id = $1 AND t.audience = 'customer' AND m.kind = 'quote' ORDER BY m.created_at DESC, m.id DESC LIMIT 1",
    )
    .bind(id)
    .fetch_optional(&mut *conn)
    .await?;
    let current = SeenQuote {
        expected_deposit: deposit,
        expected_final_price: final_price,
        expected_quote_message_id: latest,
    };
    if seen.expected_deposit.is_none() {
        // Only the one-step deposit route of apps before v1.4 and checkouts created before the server
        // snapshot get here. TODO(2027-03-01): require the card once those app versions are retired.
        tracing::warn!(booking_id = %id, "deposit without expected_deposit");
    } else if *seen != current {
        return Err(ApiError::PriceChanged(
            json!({ "current": deposit, "final_price": final_price, "quote_message_id": latest }),
        ));
    }
    Ok(current)
}

/// Deposit due on a quoted booking (10%), while the quote is still awaiting payment.
pub fn deposit_due(b: &BookingRow) -> ApiResult<i64> {
    let (Some(_), Some(deposit)) = (b.final_price, b.deposit) else {
        return Err(ApiError::Conflict("quote_not_sent"));
    };
    if b.status()? != BookingStatus::Consultation {
        return Err(ApiError::Conflict("already_confirmed"));
    }
    Ok(deposit)
}

/// `take_deposit`'s pro checks (offer gate, schedule clash) read without locks, so a PG deposit window never opens for a
/// pro who is paused or already booked then. `take_deposit` runs them again under lock when the payment settles.
pub async fn check_deposit_pro(s: &AppState, id: Uuid) -> ApiResult<()> {
    let pro: Option<Uuid> = sqlx::query_scalar("SELECT pro_id FROM quotes WHERE booking_id = $1 AND state = 'selected'")
        .bind(id)
        .fetch_optional(&s.db)
        .await?;
    let Some(pro) = pro else {
        return Ok(());
    };
    check_offer_gate(s, pro).await?;
    if schedule_clash(&mut *s.db.acquire().await?, id, "pro_id", pro).await? {
        return Err(ApiError::Conflict("schedule_overlap"));
    }
    Ok(())
}

/// Confirms a quoted booking on deposit: attaches the chosen pro and rejects the other quotes.
/// `seen` is re-checked under the booking row lock, so a re-quote racing the payment never confirms.
pub async fn take_deposit(s: &AppState, conn: &mut PgConnection, id: Uuid, deposit: i64, seen: &SeenQuote) -> ApiResult<()> {
    // Booking row first, then quotes: the same order as send_quote, so the two never deadlock.
    let final_price = check_seen_quote(conn, id, seen).await?.expected_final_price;
    // Read the chosen quote under lock so a concurrent staff change can't attach the wrong pro.
    let selected: Option<(Uuid, Uuid)> = sqlx::query_as("SELECT id, pro_id FROM quotes WHERE booking_id = $1 AND state = 'selected' FOR UPDATE")
        .bind(id)
        .fetch_optional(&mut *conn)
        .await?;
    let new_status = if selected.is_some() {
        BookingStatus::TeamAssigned
    } else {
        BookingStatus::Confirmed
    };
    let new_status = new_status.as_i16();
    let pro = selected.map(|q| q.1);
    if let Some(pro) = pro {
        check_offer_gate(s, pro).await?;
        lock_schedule(conn, pro).await?;
    }
    // `deposit = $3` and the locked price: a re-quote since the amount was read is booking_changed, never the old price.
    let moved = sqlx::query(&format!("UPDATE bookings SET status = $2, paid_amount = paid_amount + $3, pro_id = $4, accepted_at = CASE WHEN $4 IS NULL THEN NULL ELSE now() END, updated_at = now() WHERE id = $1 AND status = {} AND deposit = $3 AND final_price IS NOT DISTINCT FROM $5", BookingStatus::Consultation.as_i16()))
        .bind(id)
        .bind(new_status)
        .bind(deposit)
        .bind(pro)
        .bind(final_price)
        .execute(&mut *conn)
        .await?;
    if moved.rows_affected() == 0 {
        return Err(ApiError::Conflict("booking_changed"));
    }
    // A clash rolls the deposit back: the caller's transaction drops with the error before the charge.
    if let Some(pro) = pro
        && schedule_clash(conn, id, "pro_id", pro).await?
    {
        return Err(ApiError::Conflict("schedule_overlap"));
    }
    sqlx::query("UPDATE quotes SET state = 'rejected', updated_at = now(), seen_by_pro = FALSE WHERE booking_id = $1 AND state = 'waiting'")
        .bind(id)
        .execute(&mut *conn)
        .await?;
    Ok(())
}

/// Balance due on a completed quote booking, if it is still unpaid.
pub fn balance_due(b: &BookingRow) -> ApiResult<i64> {
    let (Some(final_price), Some(deposit)) = (b.final_price, b.deposit) else {
        return Err(ApiError::Conflict("not_quote_booking"));
    };
    if b.status()? != BookingStatus::Completed || b.balance_paid {
        return Err(ApiError::Conflict("balance_not_due"));
    }
    let balance = final_price - deposit;
    if balance <= 0 {
        return Err(ApiError::Conflict("balance_not_due"));
    }
    Ok(balance)
}

/// Marks the balance paid and releases the pro's settlement.
pub async fn take_balance(conn: &mut PgConnection, b: &BookingRow, balance: i64) -> ApiResult<()> {
    let moved = sqlx::query("UPDATE bookings SET balance_paid = TRUE, paid_amount = paid_amount + $2, updated_at = now() WHERE id = $1 AND NOT balance_paid")
        .bind(b.id)
        .bind(balance)
        .execute(&mut *conn)
        .await?;
    if moved.rows_affected() == 0 {
        return Err(ApiError::Conflict("balance_not_due"));
    }
    growth::reward_on_paid_completion(&mut *conn, b.id).await?;
    crate::points::on_completed(&mut *conn, b.id).await?;
    let completed = b.completed_at.map(local_today_at).unwrap_or_else(local_today);
    sqlx::query("UPDATE settlements SET state = 'pending', payout_date = $2 WHERE booking_id = $1 AND state = 'waiting_balance'")
        .bind(b.id)
        .bind(payout_date(local_today().max(completed)))
        .execute(&mut *conn)
        .await?;
    Ok(())
}

/// Chat line and notifications after a deposit commits. `b` must be reloaded after the commit.
pub async fn after_deposit(s: &AppState, b: &BookingRow, deposit: i64) {
    if let Some(t) = b.thread_id {
        best_effort("chat", chat::post_system(s, t, "deposit_paid", json!({ "amount": deposit }))).await;
    }
    if let Some(pro) = b.pro_id {
        best_effort(
            "notify",
            notify(
                s,
                Recipient::Pro(pro),
                "quote.selected",
                "견적이 선택됐어요",
                &b.number,
                json!({ "booking_id": b.id }),
            ),
        )
        .await;
    }
    best_effort(
        "notify",
        notify(
            s,
            Recipient::Staff,
            "booking.deposit_paid",
            "예약금 결제",
            &b.number,
            json!({ "booking_id": b.id }),
        ),
    )
    .await;
}

pub async fn after_booking_created(s: &AppState, id: Uuid, number: &str) {
    best_effort(
        "notify",
        notify(s, Recipient::Staff, "booking.created", "새 예약", number, json!({ "booking_id": id })),
    )
    .await;
}

const CHECKLIST_ITEMS: usize = 4;
const MAX_REPORT_PHOTOS: usize = 20;
const MAX_OVERRIDE_REASON_CHARS: usize = 200;

/// Completion report as both partner apps send it.
#[derive(Deserialize)]
pub struct CompletionBody {
    before_photos: Vec<String>,
    after_photos: Vec<String>,
    checklist: Vec<bool>,
    /// Owner only: why the job is completed without a recorded arrival. Audited. Ignored for team members.
    #[serde(default)]
    check_in_override: Option<String>,
}

/// A job completes only after its arrival is recorded. The owner may override with a reason, which is
/// returned for the audit row; a team member has no override.
fn check_in_gate(b: &BookingRow, member: Option<Uuid>, c: &CompletionBody) -> ApiResult<Option<String>> {
    if b.checked_in_at.is_some() {
        return Ok(None);
    }
    let reason = match (member, c.check_in_override.as_deref().map(str::trim)) {
        (None, Some(r)) if !r.is_empty() => r,
        _ => return Err(ApiError::Conflict("not_checked_in")),
    };
    if reason.chars().count() > MAX_OVERRIDE_REASON_CHARS {
        return Err(ApiError::BadRequest("override_reason_too_long"));
    }
    Ok(Some(reason.to_owned()))
}

/// What a completion settled: the team's net, and when it is paid out (None while a quote's balance is open).
pub struct Completed {
    pub net: i64,
    pub payout_date: Option<NaiveDate>,
}

/// The report's photos as stored upload names (before, after), when the report is complete: 1 to 20
/// photos on each side, uploaded by the submitter (`member`) or by the team, and every item ticked.
async fn checked_report(s: &AppState, pro: Uuid, member: Option<Uuid>, c: &CompletionBody) -> ApiResult<(Vec<String>, Vec<String>)> {
    let incomplete = || ApiError::BadRequest("completion_incomplete");
    let base = &s.config.public_base_url;
    let (Some(before), Some(after)) = (own_uploads(base, &c.before_photos), own_uploads(base, &c.after_photos)) else {
        return Err(incomplete());
    };
    let photos_ok = (1..=MAX_REPORT_PHOTOS).contains(&before.len()) && (1..=MAX_REPORT_PHOTOS).contains(&after.len());
    if !photos_ok || c.checklist.len() != CHECKLIST_ITEMS || !c.checklist.iter().all(|x| *x) {
        return Err(incomplete());
    }
    for photos in [&before, &after] {
        let owned = match member {
            Some(m) => uploads::owned(&s.db, Some(m), photos).await?,
            None => uploads::owned_by_team(&s.db, pro, photos).await?,
        };
        if !owned {
            return Err(incomplete());
        }
    }
    Ok((before, after))
}

/// Completes an assigned job. One body for the team owner and for a team member (`member`), so a
/// money rule can never reach one path only: phone gate, report checks, status move, completion
/// report, the settlement for the owner `pro`, rewards, points and the customer's notification.
/// A repeat after a lost response returns the first result and writes nothing.
pub async fn complete_job(s: &AppState, b: &BookingRow, pro: Uuid, member: Option<Uuid>, c: &CompletionBody) -> ApiResult<Completed> {
    partner_jobs::require_phone(s, pro).await?;
    let (before, after) = checked_report(s, pro, member, c).await?;
    if let Some((net, payout_date)) = partner_jobs::settled_once(&s.db, b.id, pro).await? {
        return Ok(Completed { net, payout_date });
    }
    let today = local_today();
    // A job can't be completed (and paid) before it has happened.
    if b.visit_date > today {
        return Err(ApiError::Conflict("job_not_started"));
    }
    let override_reason = check_in_gate(b, member, c)?;
    let gross = b.final_price.or(b.list_price).ok_or(ApiError::Conflict("job_unpriced"))?;
    let fee_bps: i32 = sqlx::query_scalar("SELECT fee_bps FROM pros WHERE id = $1").bind(pro).fetch_one(&s.db).await?;
    let p = payout(Won(gross), i64::from(fee_bps));
    // A quote job is paid out only after the customer's balance is in.
    let (payout_on, state) = if b.answers.is_some() {
        (None, "waiting_balance")
    } else {
        (Some(payout_date(today)), "pending")
    };
    let mut tx = s.db.begin().await?;
    let moved = sqlx::query(&format!(
        "UPDATE bookings SET status = {}, completed_at = now(), updated_at = now() WHERE id = $1 AND pro_id = $2 AND status = {}",
        BookingStatus::Completed.as_i16(),
        BookingStatus::TeamAssigned.as_i16()
    ))
    .bind(b.id)
    .bind(pro)
    .execute(&mut *tx)
    .await?;
    if moved.rows_affected() == 0 {
        return Err(ApiError::Conflict("job_not_active"));
    }
    if let Some(reason) = &override_reason {
        audit(&mut *tx, "pro", Some(pro), "check_in.override", &b.id.to_string(), json!({ "reason": reason })).await?;
    }
    sqlx::query("INSERT INTO completion_reports (booking_id, before_photos, after_photos, checklist, submitted_by) VALUES ($1,$2,$3,$4,$5)")
        .bind(b.id)
        .bind(&before)
        .bind(&after)
        .bind(json!(c.checklist))
        .bind(member.unwrap_or(pro))
        .execute(&mut *tx)
        .await?;
    sqlx::query("INSERT INTO settlements (pro_id, booking_id, gross, fee, net, payout_date, state) VALUES ($1,$2,$3,$4,$5,$6,$7)")
        .bind(pro)
        .bind(b.id)
        .bind(p.gross.0)
        .bind(p.fee.0)
        .bind(p.net.0)
        .bind(payout_on)
        .bind(state)
        .execute(&mut *tx)
        .await?;
    growth::reward_on_paid_completion(&mut tx, b.id).await?;
    crate::points::on_completed(&mut tx, b.id).await?;
    // Queued in the same transaction: every committed completion reaches the customer, even after a crash.
    let notice = enqueue(
        &mut *tx,
        Recipient::User(b.user_id),
        "booking.completed",
        "청소가 끝났어요",
        "전후 사진을 확인하고 후기를 남겨 주세요",
        json!({ "booking_id": b.id, "status": 3 }),
    )
    .await?;
    tx.commit().await?;
    if let Some(t) = b.thread_id {
        best_effort("chat", chat::post_system(s, t, "job_completed", json!({}))).await;
    }
    deliver(s, notice, Utc::now()).await;
    Ok(Completed {
        net: p.net.0,
        payout_date: payout_on,
    })
}
