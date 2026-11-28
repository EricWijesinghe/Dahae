// Copyright (c) 2026 Eric Wijesinghe. All rights reserved.
// SPDX-License-Identifier: LicenseRef-Proprietary

//! Install facts at first boot of a pack-aware release. An install that already has real staff was running the
//! Korean product, so it gets `install.country` and its companions from the active pack (and `install.locked_at`
//! if it ever took a payment). A fresh install is left unset, so the setup wizard asks. Runs once per database:
//! a marker row decides, so a fresh install that creates its owner later is never switched to KR silently.
//!
//! The marker of a fresh install carries `gated`: the go-live gates apply to it (`golive::enforced`). 1.6.6 wrote
//! markers without it; `upgrade_marker` settles those once, at the first boot of a release with the gates.

use super::REAL_STAFF_EXISTS;
use crate::{
    error::{ApiError, ApiResult},
    pack::Pack,
    settings_registry::{self, storage_key},
    state::AppState,
};
use serde_json::{Value, json};
use sqlx::{PgConnection, PgPool, Postgres, Transaction};

/// Written once, in the same transaction as the facts; its presence means first boot already ran.
pub const MARKER_KEY: &str = "install.first_boot";
/// The marker field saying the install's first boot ran on a release with the go-live gates.
pub const GATED: &str = "gated";

/// The first time a non-demo payment was taken, if any. Refunded payments were taken too.
const FIRST_PAYMENT_AT: &str = "SELECT to_char(MIN(p.created_at) AT TIME ZONE 'UTC', 'YYYY-MM-DD\"T\"HH24:MI:SS\"Z\"') FROM payments p \
     WHERE p.status IN ('paid', 'partially_refunded', 'refunded') \
     AND NOT EXISTS (SELECT 1 FROM demo_rows d WHERE d.tbl = 'payments' AND d.row_key = p.id::text)";

/// Records install facts on the first boot. Returns whether the facts were written (an existing install).
pub async fn first_boot(db: &PgPool, pack: &Pack) -> ApiResult<bool> {
    let mut tx = db.begin().await?;
    let first: Option<String> = sqlx::query_scalar("INSERT INTO settings (key, value) VALUES ($1, '{}'::jsonb) ON CONFLICT (key) DO NOTHING RETURNING key")
        .bind(MARKER_KEY)
        .fetch_optional(&mut *tx)
        .await?;
    if first.is_none() {
        return Ok(false);
    }
    let existing: bool = sqlx::query_scalar(REAL_STAFF_EXISTS).fetch_one(&mut *tx).await?;
    let marker = if existing {
        record_existing(&mut tx, pack).await?;
        json!({ "auto_country": pack.id })
    } else {
        json!({ "auto_country": null, GATED: true })
    };
    set_marker(&mut tx, marker).await?;
    tx.commit().await?;
    Ok(existing)
}

/// Settles a marker 1.6.6 wrote for a server with no staff then (`auto_country` null, no `gated`). One that has
/// since got real staff, taken a payment or set up a live payment gateway was already running the Korean product:
/// it is recorded as existing, as `first_boot` would have, so the gates never block it. Anything else is still a
/// fresh install and becomes gated. Runs at every boot; a settled marker is left alone.
pub async fn upgrade_marker(s: &AppState) -> ApiResult<()> {
    if !legacy(read_marker(&s.db).await?.as_ref()) {
        return Ok(());
    }
    let enabled = crate::routes::payments::enabled_codes(&s.db).await?;
    let mut live_gateway = false;
    for g in s.providers.integ().payment_gateways(&enabled) {
        live_gateway |= crate::golive::is_live(s, g).await?;
    }
    let mut tx = s.db.begin().await?;
    let still: Option<Value> = sqlx::query_scalar("SELECT value FROM settings WHERE key = $1 FOR UPDATE")
        .bind(MARKER_KEY)
        .fetch_optional(&mut *tx)
        .await?;
    if !legacy(still.as_ref()) {
        return Ok(());
    }
    let staff: bool = sqlx::query_scalar(REAL_STAFF_EXISTS).fetch_one(&mut *tx).await?;
    let paid: Option<String> = sqlx::query_scalar(FIRST_PAYMENT_AT).fetch_one(&mut *tx).await?;
    let existing = staff || paid.is_some() || live_gateway;
    let marker = if existing {
        record_existing(&mut tx, &s.pack).await?;
        json!({ "auto_country": s.pack.id, "upgraded": true })
    } else {
        json!({ "auto_country": null, GATED: true })
    };
    set_marker(&mut tx, marker).await?;
    tx.commit().await?;
    tracing::info!(existing, staff, paid = paid.is_some(), live_gateway, "1.6.6 install marker settled");
    Ok(())
}

async fn read_marker(db: &PgPool) -> ApiResult<Option<Value>> {
    Ok(sqlx::query_scalar("SELECT value FROM settings WHERE key = $1")
        .bind(MARKER_KEY)
        .fetch_optional(db)
        .await?)
}

/// A marker written before the gates for a server that had no staff then.
fn legacy(m: Option<&Value>) -> bool {
    m.is_some_and(|m| m.get(GATED).is_none() && !m["auto_country"].is_string())
}

async fn set_marker(tx: &mut Transaction<'_, Postgres>, marker: Value) -> ApiResult<()> {
    sqlx::query("UPDATE settings SET value = $2 WHERE key = $1")
        .bind(MARKER_KEY)
        .bind(marker)
        .execute(&mut **tx)
        .await?;
    Ok(())
}

/// The pack's install facts for a server that was already running the Korean product, the lock if it ever took a
/// payment, and the audit row. Never overwrites a stored fact.
async fn record_existing(tx: &mut Transaction<'_, Postgres>, pack: &Pack) -> ApiResult<()> {
    let locked_at: Option<String> = sqlx::query_scalar(FIRST_PAYMENT_AT).fetch_one(&mut **tx).await?;
    let mut facts = vec![
        ("install.country", json!(pack.id)),
        ("install.currency", json!(pack.currency.code)),
        ("install.tz", json!(pack.zones.first())),
        ("install.locales", json!(pack.locales)),
        ("install.pack_version_applied", json!(pack.version)),
    ];
    facts.extend(locked_at.as_ref().map(|at| ("install.locked_at", json!(at))));
    for (key, value) in &facts {
        write_fact(tx, key, value).await?;
    }
    let data = json!({ "country": pack.id, "pack_version": pack.version, "locked_at": locked_at });
    sqlx::query("INSERT INTO audit_log (actor_role, action, target, data) VALUES ('system', 'install.auto_country', 'install.country', $1)")
        .bind(data)
        .execute(&mut **tx)
        .await?;
    tracing::info!(country = %pack.id, locked = locked_at.is_some(), "existing install: country facts recorded");
    Ok(())
}

/// Locks the install at its first live payment: writes `install.locked_at` (now) when it is unset. A test-key or
/// dev-mode payment (`live` false) never locks, so the test payments of preview leave the country step open. Runs
/// in the payment's transaction, so an install whose first boot found no payment still locks.
pub async fn lock_on_payment(conn: &mut PgConnection, live: bool) -> ApiResult<()> {
    if !live {
        return Ok(());
    }
    sqlx::query(
        "INSERT INTO settings (key, value) VALUES ($1, to_jsonb(to_char(now() AT TIME ZONE 'UTC', 'YYYY-MM-DD\"T\"HH24:MI:SS\"Z\"'))) \
         ON CONFLICT (key) DO NOTHING",
    )
    .bind(storage_key("install.locked_at"))
    .execute(conn)
    .await?;
    Ok(())
}

/// One registry value, checked against the registry first so a pack value outside its options stops the boot.
/// Never overwrites a stored value.
async fn write_fact(tx: &mut Transaction<'_, Postgres>, key: &str, value: &Value) -> ApiResult<()> {
    let spec = settings_registry::find(key).ok_or_else(|| ApiError::Internal(format!("unknown setting {key}")))?;
    let stored = settings_registry::validate(spec, value).map_err(|_| ApiError::Internal(format!("pack value for {key} fails the registry")))?;
    sqlx::query("INSERT INTO settings (key, value) VALUES ($1, $2) ON CONFLICT (key) DO NOTHING")
        .bind(storage_key(key))
        .bind(stored)
        .execute(&mut **tx)
        .await?;
    Ok(())
}
