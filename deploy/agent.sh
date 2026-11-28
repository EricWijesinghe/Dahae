#!/usr/bin/env bash
# Copyright (c) 2026 Eric Wijesinghe. All rights reserved.
# SPDX-License-Identifier: LicenseRef-Proprietary

# 다해 서버 작업 실행기. root 로 돌고, systemd 가 jobs/inbox 에 작업 파일이 생기면 깨워요 (1분마다도 한 번 봐요).
# 작업 파일은 API 컨테이너가 써요. 이 파일은 정해진 명령만 실행하고, 파일 내용을 셸로 해석하지 않아요.
#   사용법: agent.sh run   (dahae-agent.service 가 불러요)
# 작업 파일 형식: id=<UUIDv7>, kind=<종류>, arg=<값>, token=<32자리 16진수, 선택> 줄만 허용해요. 그 밖의 줄·키·중복은 거부해요.
# 승인이 필요한 작업(update-tag, rollback, domain-set, edition)은 승인 칸(host/awaiting.job)에 하나만 두고, 서버 승인 코드(<id>.approve)가 맞을 때만 실행해요.
set -euo pipefail

JOBS=${DAHAE_JOBS:-/opt/malkkeum/jobs}
HOST_DIR=${DAHAE_HOST_DIR:-/opt/malkkeum/host}
DIR=${DAHAE_DIR:-/opt/malkkeum}
CLI=${DAHAE_CLI:-/usr/local/bin/dahae}
JOB_UID=${DAHAE_JOB_UID:-10001}     # API 컨테이너의 사용자 번호: 이 번호가 아닌 주인의 파일은 무시해요
LOCK=${DAHAE_LOCK:-/run/dahae.lock} # 예약 작업(cron)과 같은 잠금
RUN_TIMEOUT=${DAHAE_RUN_TIMEOUT:-1800}
UPDATE_RUN_TIMEOUT=${DAHAE_UPDATE_RUN_TIMEOUT:-21600} # 백업·업데이트·채널·되돌리기는 사진 파일까지 백업해요: 큰 사진 보관소도 끝날 만큼 길게
LOCK_WAIT=$((UPDATE_RUN_TIMEOUT + 60)) # 잠금 대기는 가장 긴 작업의 제한 시간보다 길어야 뒤의 작업이 버려지지 않아요
# 한 번 실행에는 작업 하나만 돌려요 (잠금 대기 + 호스트 정보 + 작업 하나 < systemd TimeoutStartSec, install.sh)
JOB_RAN=""
OWNER_UID=${DAHAE_OWNER_UID:-0}     # 상태·작업·호스트 폴더의 주인: 관리자(root)만 쓸 수 있어야 해요
JOB_RUNNING=""
JOB_TOKEN=""
JOB_WHY=""                          # 실패 이유(이 파일의 고정 문장만): 콘솔에 상태와 함께 보여요
MAX_JOB_BYTES=4096
ID_WINDOW_MS=900000                 # 작업 번호(UUIDv7)의 시각은 15분 안이어야 해요
ID_SKEW_MS=2000                     # 폴더 감시로 바로 받으면 번호 시각이 지금보다 조금 앞설 수 있어요 (같은 초 안)
MAX_JOB_LINES=8
PROGRESS_KEEP_MIN=10                # 공개 진행 파일은 작업이 끝난 뒤 10분만 남아요
OUT_KEEP_MIN=10                     # 결과 파일(out/)도 10분만 남아요
STATUS_KEEP_DAYS=30                 # 상태·단계 기록은 30일 보관해요
LEDGER_KEEP_MIN=1440                # 작업 번호 기록은 하루 보관해요 (15분 창 밖이라 안전해요)
RC_ROLLED_BACK=3                    # dahae update 가 이전 버전으로 되돌렸을 때의 종료 코드
MIN_CLI_REV=3                       # host.json 에 적는, 이 실행기가 요구하는 관리 명령의 최소 판
SCHEDULE_RE='^(off|(mon|tue|wed|thu|fri|sat|sun)@([01][0-9]|2[0-3]):[0-5][0-9])$'
HB_URL_RE='^https://[A-Za-z0-9.-]+(:[0-9]{1,5})?(/[A-Za-z0-9._~%/:@+=?-]*)?$'   # install.sh 와 같은 규칙
DOMAIN_RE='^([a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?\.)+([a-z]{2,63}|xn--[a-z0-9-]{1,59})$'
IP_CHARS_RE='^[0-9A-Fa-f:.]{3,45}$'
APPROVAL_KEY="$HOST_DIR/approval.key"
APPROVAL_STEP="$HOST_DIR/approval.last-step"
SLOT_JOB="$HOST_DIR/awaiting.job"
SLOT_META="$HOST_DIR/awaiting.meta"
APPROVAL_TTL_SEC=600                # 승인 칸의 작업은 10분 안에 승인해야 해요
APPROVAL_MAX_TRIES=5                # 승인 코드를 이만큼 틀리면 그 작업을 취소해요
APPROVE_MAX_BYTES=64
APPROVAL_FAILS="$HOST_DIR/approval.fails"   # 틀린 승인 코드의 시각 기록 (한 줄에 한 번)
APPROVAL_FAIL_MAX=10                # 한 시간 안에 이만큼 틀리면 승인을 잠가요 (owner-reset 이나 1시간 뒤에 풀려요)
APPROVAL_FAIL_WINDOW_SEC=3600
OWNER_FILE="$HOST_DIR/owner.json"   # 승인 코드를 만든 사장님 계정 번호
KEYS_PASS_HEX_RE='^([0-9a-f]{2}){12,256}$' # 비밀 키 사본의 잠금 비밀번호 (UTF-8 바이트를 16진수로, 12~256 바이트)
RC_PAYOUTS_IN_DOUBT=4               # dahae rollback 이 정산 확인 때문에 멈췄을 때의 종료 코드
RC_TOOLS_STALE=5                    # 새(또는 되돌린) 버전은 정상인데 관리 도구만 바꾸지 못했을 때 (dahae update·rollback)
RC_NO_PREVIOUS=6                    # dahae rollback: 되돌릴 이전 버전 기록이 없어요
LOG_MIN_LINES=50
LOG_MAX_LINES=2000

# 메시지는 두 칸이에요: 한국어, 영어 (L 한국어 영어). 언어는 설치 프로그램이 .env 에 적은 INSTALL_LANG 을 따라요.
# Messages come in two columns, Korean then English; the language is the install's (install.sh ui_lang, same rules).
ui_lang() { # ui_lang env파일 -> ko|en
  local v="${DAHAE_LANG:-${MALKKEUM_LANG:-}}"
  [ -n "$v" ] || v=$({ grep -E '^INSTALL_LANG=' "$1" 2>/dev/null || true; } | tail -n1 | cut -d= -f2-)
  # .env is root's (600): someone else reads the copy the installer leaves readable, else Korean (an existing install)
  if [ -z "$v" ] && [ -e "$1" ] && [ ! -r "$1" ]; then v=$(head -n1 "$(dirname "$1")/install-lang" 2>/dev/null || true); v=${v:-ko}; fi
  if [ -z "$v" ] && grep -Eq '^API_IMAGE=.' "$1" 2>/dev/null; then v=ko; fi
  [ -n "$v" ] || v=${LC_ALL:-${LANG:-}}
  case "$v" in ko*) printf ko ;; *) printf en ;; esac
}
UI_LANG=$(ui_lang "$DIR/.env")
L() { if [ "${UI_LANG:-en}" = ko ]; then printf '%s' "$1"; else printf '%s' "${2:-$1}"; fi; }
Lf() { # Lf 한국어형식 영어형식 값...
  local f; f=$(L "$1" "$2"); shift 2
  # shellcheck disable=SC2059 # the format is one of two fixed catalogue strings
  printf -- "$f" "$@"
}
warn() { printf '! %s\n' "$(L "$@")" >&2; }
die()  { printf '✘ %s\n' "$(L "$@")" >&2; exit 1; }

# ---- 상태 기록 (사용자에게 보여요: 단계 줄만, 명령 출력은 남기지 않아요) ----
write_file() { # write_file 경로 내용 : 임시 파일에 쓴 뒤 바꿔요 (이름이 같은 링크는 따르지 않아요)
  local dst="$1" tmp
  tmp=$(mktemp "$(dirname -- "$dst")/.tmp.XXXXXX") || return 1
  if printf '%s\n' "$2" > "$tmp" && chmod 0644 -- "$tmp" && mv -fT -- "$tmp" "$dst"; then
    return 0
  fi
  rm -f -- "$tmp"; return 1
}

say_step() { # say_step 기호 내용 : 단계 줄을 덧붙여요 (기록이 안 돼도 작업은 계속해요)
  local log="$JOBS/status/$JOB_ID.log"
  # shortcut: -L 검사와 쓰기 사이에 틈이 남아요. status/ 가 관리자 소유라야 API 가 링크를 못 만들어요 (dir_ok)
  # shellcheck disable=SC2015 # the fallback is meant to run when either test fails
  [ ! -L "$log" ] && printf '%s %s\n' "$1" "$2" >> "$log" || warn "단계 기록을 못 했어요" "Could not record the step"
}

set_state() { # set_state 상태 [이유] : status/<id>.json 을 쓰고, 공개 토큰이 있으면 public/<토큰>.json 에도 상태만 써요. 이유는 고정 문장만 받아요
  local step=""
  [ -z "${2:-}" ] || step=$(printf ',"step":"%s"' "$2")
  write_file "$JOBS/status/$JOB_ID.json" "$(printf '{"id":"%s","kind":"%s","state":"%s"%s}' "$JOB_ID" "$JOB_KIND" "$1" "$step")" || return 1
  [ -z "$JOB_TOKEN" ] || write_file "$JOBS/public/$JOB_TOKEN.json" "$(printf '{"state":"%s"}' "$1")" || warn "공개 진행 상태를 못 남겼어요" "Could not record the public progress"
}

# ---- 검사 (규칙 2~6) ----
copy_small() { # copy_small 파일 사본 최대바이트 : 일반 파일과 주인을 확인하고, 한 번만 읽어 사본을 만들어요
  local f="$1" c="$2" max="$3" uid size
  [ ! -L "$f" ] && [ -f "$f" ] || return 1
  uid=$(stat -c %u -- "$f") && size=$(stat -c %s -- "$f") || return 1
  [ "$uid" = "$JOB_UID" ] && [ "$size" -le "$max" ] || return 1
  timeout 5 head -c $((max + 1)) -- "$f" > "$c" || return 1  # 바꿔치기된 FIFO 라도 5초 안에 끝나요
  [ "$(stat -c %s -- "$c")" -le "$max" ]
}

job_copy() { copy_small "$1" "$2" "$MAX_JOB_BYTES"; } # job_copy 작업파일 사본 : 작업 파일의 사본을 만들어요

job_parse() { # job_parse 사본 : key=value 줄만 읽어 JOB_ID·JOB_KIND·JOB_ARG·JOB_TOKEN 에 넣어요 (source·eval 없음)
  local k v n=0 seen=" "
  JOB_ID="" JOB_KIND="" JOB_ARG="" JOB_TOKEN=""
  while IFS='=' read -r k v || [ -n "$k" ]; do
    n=$((n + 1)); [ "$n" -le "$MAX_JOB_LINES" ] || return 1
    case "$v" in *\\*|*$'\r'*|*=*) return 1 ;; esac
    case "$seen" in *" $k "*) return 1 ;; esac
    seen="$seen$k "
    case "$k" in
      id) JOB_ID=$v ;;
      kind) JOB_KIND=$v ;;
      arg) JOB_ARG=$v ;;
      token) JOB_TOKEN=$v ;;
      *) return 1 ;;
    esac
  done < "$1"
  [ -n "$JOB_ID" ] && [ -n "$JOB_KIND" ]
}

id_fresh() { # id_fresh 번호 : UUIDv7 이고, 시각이 15분 안이며 미래가 아니어야 해요 (2초 여유)
  local id="$1" hex ms now
  printf '%s' "$id" | grep -Eq '^[0-9a-f]{8}-[0-9a-f]{4}-7[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$' || return 1
  hex=${id//-/}; hex=${hex:0:12}
  # 밀리초로 비교해요: 초 단위로 내리면 같은 초 안에 만든 번호가 '미래'로 보여 거부됐어요 (콘솔의 키 사본 확인이 그렇게 막혔어요)
  ms=$((16#$hex)); now=$(date +%s%3N)
  case "$now" in *[!0-9]*|'') now=$(($(date +%s) * 1000 + 999)) ;; esac # %N 이 없는 date 에선 그 초의 끝으로 봐요
  [ "$ms" -le $((now + ID_SKEW_MS)) ] && [ $((now - ms)) -le "$ID_WINDOW_MS" ]
}

env_val() { # env_val 키 : .env 의 값을 읽어요 (source 하지 않아요). 없으면 빈 값
  { grep -E "^$1=" "$DIR/.env" 2>/dev/null || true; } | tail -n1 | cut -d= -f2-
}

is_high_kind() { case "$1" in update-tag|rollback|domain-set|edition) return 0 ;; *) return 1 ;; esac; } # 서버 승인이 필요한 종류

tag_ok() { # 정식 채널은 vX.Y.Z 만 받아요. 베타 채널만 -접미사를 받아요
  printf '%s' "$1" | grep -Eq '^v[0-9]+\.[0-9]+\.[0-9]+$' && return 0
  [ "$(env_val CHANNEL)" = beta ] && printf '%s' "$1" | grep -Eq '^v[0-9]+\.[0-9]+\.[0-9]+-[0-9A-Za-z.]{1,40}$'
}

ver_key() { # ver_key 태그 : 정렬 키 (같은 번호에서는 정식판이 베타보다 높아요: v2.1.0 > v2.1.0-beta.1)
  case "$1" in *-*) printf '%s\t0%s\n' "${1%%-*}" "${1#*-}" ;; *) printf '%s\t1\n' "$1" ;; esac
}

tag_newer() { # 설치 기록의 가장 높은 버전보다 높아야 해요. 기록이 없으면 현재 버전을 몰라서 거부해요 (낮추기 금지)
  local hist top new
  hist=$(grep -E '^v[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.]{1,40})?$' -- "$HOST_DIR/version-history" 2>/dev/null) || return 1
  top=$(while IFS= read -r v; do ver_key "$v"; done <<< "$hist" | sort -V | tail -n1)
  new=$(ver_key "$1")
  [ "$new" != "$top" ] && [ "$(printf '%s\n%s\n' "$top" "$new" | sort -V | tail -n1)" = "$new" ]
}

private_ipv4() { # 사설·루프백·링크 로컬·예약 주소이면 성공해요
  case "$1" in
    0.*|10.*|127.*|169.254.*|192.168.*|172.1[6-9].*|172.2[0-9].*|172.3[01].*) return 0 ;;
    100.6[4-9].*|100.[7-9][0-9].*|100.1[01][0-9].*|100.12[0-7].*) return 0 ;; # 100.64.0.0/10 (공유 주소)
    22[4-9].*|23[0-9].*|24[0-9].*|25[0-5].*) return 0 ;;                       # 멀티캐스트·예약
  esac
  return 1
}

public_host_ok() { # public_host_ok 호스트 : 점이 있는 공개 이름이고, 풀린 모든 주소가 공개 주소여야 해요
  local h="$1" ips ip
  printf '%s' "$h" | grep -Eq '^([A-Za-z0-9-]+\.)+[A-Za-z]{2,63}$' || return 1
  ips=$(getent ahostsv4 "$h" 2>/dev/null | awk '{ print $1 }' | sort -u) || return 1
  [ -n "$ips" ] || return 1
  while IFS= read -r ip; do
    printf '%s' "$ip" | grep -Eq '^([0-9]{1,3}\.){3}[0-9]{1,3}$' || return 1
    private_ipv4 "$ip" && return 1
  done <<< "$ips"
  return 0
}

heartbeat_url_ok() { # heartbeat_url_ok 주소 : https 이고 공개 이름이어야 해요 (이 서버의 내부 주소·IP 는 안 돼요)
  local host
  printf '%s' "$1" | grep -Eq "$HB_URL_RE" || return 1
  host=${1#https://}; host=${host%%[:/]*}
  public_host_ok "$host"
}

log_arg_ok() { # 로그 값은 서비스:줄 수 (api|web|db, 50~2000 줄)
  local n
  printf '%s' "$JOB_ARG" | grep -Eq '^(api|web|db):[0-9]{2,4}$' || return 1
  n=${JOB_ARG#*:}
  [ "$n" -ge "$LOG_MIN_LINES" ] && [ "$n" -le "$LOG_MAX_LINES" ]
}

job_args_ok() { # 종류와 값의 짝이 맞아야 해요. 목록에 없는 종류는 이 실행기에서 돌리지 않아요
  case "$JOB_KIND" in
    logs|offsite-list|domain-check|domain-set|update-tag|rollback|host-approval-enroll|keys-backup|edition) [ -n "$JOB_TOKEN" ] || return 1 ;; # 결과·요약을 공개 파일로 남기려면 토큰이 있어야 해요
  esac
  case "$JOB_KIND" in
    status-refresh|backup-now|update|update-skip|offsite-list|rollback|keys-confirm) [ -z "$JOB_ARG" ] ;;
    keys-backup) printf '%s' "$JOB_ARG" | grep -Eq "$KEYS_PASS_HEX_RE" ;;
    update-tag) tag_ok "$JOB_ARG" && tag_newer "$JOB_ARG" ;;
    logs) log_arg_ok ;;
    domain-check|domain-set) printf '%s' "$JOB_ARG" | grep -Eq "$DOMAIN_RE" ;;
    heartbeat) [ "$JOB_ARG" = off ] || heartbeat_url_ok "$JOB_ARG" ;;
    host-approval-enroll) printf '%s' "$JOB_ARG" | grep -Eq '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$' ;;
    channel) case "$JOB_ARG" in stable|beta) ;; *) return 1 ;; esac ;;
    edition) edition_offered "$JOB_ARG" ;;
    restart) case "$JOB_ARG" in api|web|db|all) ;; *) return 1 ;; esac ;;
    schedule) printf '%s' "$JOB_ARG" | grep -Eq "$SCHEDULE_RE" ;;
    *) return 1 ;;
  esac
}

edition_offered() { # edition_offered 이름 : 설치 프로그램이 이 도메인에 열어 둔 판(.env EDITIONS_OFFERED, 쉼표 목록)에 있어야 해요
  printf '%s' "$1" | grep -Eq '^[a-z][a-z0-9-]{1,30}$' || return 1
  case ",$(env_val EDITIONS_OFFERED)," in *",$1,"*) return 0 ;; *) return 1 ;; esac
}

token_ok() { # 공개 토큰은 없거나, 32자리 16진수여야 해요 (파일 이름으로 쓰여요)
  [ -z "$JOB_TOKEN" ] || printf '%s' "$JOB_TOKEN" | grep -Eq '^[0-9a-f]{32}$'
}

ledger_take() { # ledger_take 번호 : 처음 보는 번호면 기록하고 성공해요. 같은 번호가 또 오면 실패해요 (다시 실행 막기)
  ( set -C; : > "$JOBS/work/done/$1" ) 2>/dev/null
}

# ---- 서버 승인 (TOTP, RFC 6238: HMAC-SHA1, 30초, 6자리) ----
totp_at() { # totp_at 비밀(base32) 시각(초) : 그 시각의 6자리 코드. 비밀은 표준 입력으로만 받아요 (명령 줄 인자에 두지 않아요)
  printf '%s' "$1" | python3 -c '
import base64, hashlib, hmac, struct, sys
key = base64.b32decode(sys.stdin.read().strip())
mac = hmac.new(key, struct.pack(">Q", int(sys.argv[1]) // 30), hashlib.sha1).digest()
off = mac[-1] & 15
print("%06d" % ((struct.unpack(">I", mac[off:off + 4])[0] & 0x7fffffff) % 1000000))
' "$2" 2>/dev/null
}

approval_secret() { # 서버 승인 비밀(base32 32자리). 없거나 모양이 다르면 빈 값
  local s
  [ -f "$APPROVAL_KEY" ] && [ ! -L "$APPROVAL_KEY" ] || return 0
  s=$(head -n1 -- "$APPROVAL_KEY")
  printf '%s' "$s" | grep -Eq '^[A-Z2-7]{32}$' && printf '%s' "$s"
  return 0
}

last_step() { # 마지막으로 받은 승인 단계 (없으면 0)
  local v
  v=$(head -n1 -- "$APPROVAL_STEP" 2>/dev/null || true)
  case "$v" in ''|*[!0-9]*) echo 0 ;; *) echo "$v" ;; esac
}

verify_code() { # verify_code 코드 : 앞뒤 한 단계 안에서 맞는 코드를 찾고, 쓴 단계는 기록해 다시 받지 않아요
  local code="$1" key now step last s
  key=$(approval_secret); [ -n "$key" ] || return 1
  now=$(date +%s); step=$((now / 30)); last=$(last_step)
  for s in $((step - 1)) "$step" $((step + 1)); do
    [ "$s" -gt "$last" ] || continue
    [ "$(totp_at "$key" $((s * 30)))" = "$code" ] || continue
    write_file "$APPROVAL_STEP" "$s" || return 1
    return 0
  done
  return 1
}

slot_is() { grep -qxF "id=$1" -- "$SLOT_JOB" 2>/dev/null; } # 승인 칸의 작업 번호가 이 번호인가

slot_field() { # slot_field 이름 : 승인 칸 기록의 숫자 값 (없으면 0)
  local v
  v=$(sed -n "s/^$1=\([0-9]\{1,12\}\)\$/\1/p" "$SLOT_META" 2>/dev/null | head -n1)
  printf '%s' "${v:-0}"
}

clear_slot() { rm -f -- "$SLOT_JOB" "$SLOT_META"; }

cancel_slot() { # cancel_slot 이유 : 승인 칸의 작업을 취소로 남기고 칸을 비워요
  local reason="$1"
  if ! job_parse "$SLOT_JOB"; then clear_slot; return 0; fi
  say_step "!" "$reason"
  set_state cancelled || warn "취소 상태를 못 남겼어요" "Could not record the cancelled state"
  # 지금 맞는 코드는 모두 써 버린 것으로 해요: API 가 받아 둔 코드로 다음에 올린 작업을 승인하지 못해요
  write_file "$APPROVAL_STEP" "$(( $(date +%s) / 30 + 1 ))" || warn "승인 단계를 못 남겼어요" "Could not record the approval step"
  clear_slot
}

expire_slot() { # 승인 시간이 지난 작업은 취소해요 (실행기가 돌 때마다 봐요)
  [ -e "$SLOT_JOB" ] || return 0
  if [ "$(date +%s)" -ge "$(slot_field expires)" ]; then cancel_slot "$(L "승인 시간(10분)이 지나서 취소했어요" "Cancelled: the approval time (10 minutes) ran out")"; fi
  return 0
}

prev_version() { # 되돌리면 올라올 버전: PREV_API_IMAGE 이미지의 버전 표시 (vX.Y.Z[-접미사] 만, 모르면 '버전 모름')
  local img v=""
  img=$(env_val PREV_API_IMAGE)
  [ -z "$img" ] || v=$(timeout 20 docker image inspect -f '{{index .Config.Labels "org.opencontainers.image.version"}}' "$img" 2>/dev/null) || v=""
  case "$v" in [0-9]*) v="v$v" ;; esac
  if printf '%s' "$v" | grep -Eq '^v[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.]{1,40})?$'; then printf '%s' "$v"; else L '버전 모름' 'version unknown'; fi
}

summary_for() { # 서버가 직접 쓰는 요약 (값은 이미 검사를 통과한 것만 들어가요)
  case "$1" in
    update-tag) Lf '업데이트: %s 버전으로 바꿔요 (먼저 백업해요)' 'Update: switch to version %s (backs up first)' "$2" ;;
    rollback) Lf '이전 버전으로 되돌려요: %s (데이터는 그대로예요)' 'Roll back to the previous version: %s (data stays as it is)' "$(prev_version)" ;;
    domain-set) Lf '도메인을 %s 로 바꿔요 (예전 주소도 계속 응답해요)' 'Change the domain to %s (the old address keeps answering)' "$2" ;;
    edition) Lf '업데이트 판을 %s 로 바꿔요 (먼저 백업해요. 데이터·키·도메인·앱은 그대로예요)' 'Switch the update edition to %s (backs up first; data, keys, domain and apps stay as they are)' "$2" ;;
  esac
}

hold_for_approval() { # hold_for_approval 사본 : 승인 칸에 하나만 두고, 서버가 쓴 요약을 공개 파일에 남겨요
  local copy="$1"
  # 거부 이유는 단계 줄과 상태 파일(step)에 남겨요: 콘솔이 사장님께 그대로 보여 줘요
  [ -n "$(approval_secret)" ] || { rm -f -- "$copy"; refuse_held "$(L "서버 승인 코드가 없어요. 설정에서 먼저 만들어 주세요" "There is no server approval code. Create one in Settings first")"; return 1; }
  approval_locked && { rm -f -- "$copy"; refuse_held "$(L "틀린 승인 코드가 많아서 승인이 잠겨 있어요 (1시간 뒤에 풀려요)" "Approval is locked after too many wrong codes (it unlocks in an hour)")"; return 1; }
  [ ! -e "$SLOT_JOB" ] || { rm -f -- "$copy"; refuse_held "$(L "다른 작업이 서버 승인을 기다리고 있어요" "Another job is waiting for server approval")"; return 1; } # 승인 칸이 차 있으면 두 번째 작업은 거부해요
  mv -f -- "$copy" "$SLOT_JOB" || { rm -f -- "$copy"; return 1; }
  write_file "$SLOT_META" "$(printf 'expires=%s\ntries=0' $(( $(date +%s) + APPROVAL_TTL_SEC )))" || return 1
  set_state awaiting_approval || warn "승인 대기 상태를 못 남겼어요" "Could not record the waiting-for-approval state"
  say_step "!" "$(L "서버 승인을 기다려요" "Waiting for server approval")"
  [ -z "$JOB_TOKEN" ] || write_file "$JOBS/public/$JOB_TOKEN.json" \
    "$(printf '{"state":"awaiting_approval","summary":"%s"}' "$(summary_for "$JOB_KIND" "$JOB_ARG")")" || warn "서버 요약을 못 남겼어요" "Could not record the server summary"
}

refuse_held() { # refuse_held 이유 : 승인 칸에 두지 못한 작업을 이유와 함께 거부해요 (이유는 이 파일의 고정 문장만)
  warn "$1"; say_step "✘" "$1"; reject_job "$JOB_ID" "$1"
}

approval_issuer() { # 인증 앱에 보이는 이름: 이 서버의 도메인 (모양이 다르면 server)
  local d; d=$(env_val DOMAIN)
  if printf '%s' "$d" | grep -Eq "$DOMAIN_RE"; then printf '%s' "$d"; else printf 'server'; fi
}

approval_locked() { # 한 시간 안에 틀린 코드가 많으면 잠가요 (승인도, 새 승인 작업도 받지 않아요). owner-reset 이 기록을 지워요
  local since n
  since=$(( $(date +%s) - APPROVAL_FAIL_WINDOW_SEC ))
  n=$(awk -v s="$since" '$1 + 0 >= s + 0 { n++ } END { print n + 0 }' "$APPROVAL_FAILS" 2>/dev/null || true)
  [ "${n:-0}" -ge "$APPROVAL_FAIL_MAX" ]
}

record_approval_fail() { # 틀린 승인 코드를 기록해요 (지난 한 시간 것만 남겨요). 기록이 안 되면 그 작업을 취소하고 실패해요
  local since
  since=$(( $(date +%s) - APPROVAL_FAIL_WINDOW_SEC ))
  write_file "$APPROVAL_FAILS" "$({ cat -- "$APPROVAL_FAILS" 2>/dev/null || true; date +%s; } | awk -v s="$since" '$1 + 0 >= s + 0')" && return 0
  cancel_slot "$(L "승인 실패 기록을 못 남겨서 취소했어요" "Cancelled: the failed approval could not be recorded")"; return 1
}

slot_try_fail() { # 틀린 승인 코드: 여러 번 틀리면 그 작업을 취소해요
  local tries
  record_approval_fail || return 0
  tries=$(( $(slot_field tries) + 1 ))
  if [ "$tries" -ge "$APPROVAL_MAX_TRIES" ]; then
    cancel_slot "$(L "승인 코드를 여러 번 틀려서 취소했어요" "Cancelled: the approval code was wrong too many times")"
  else
    write_file "$SLOT_META" "$(printf 'expires=%s\ntries=%s' "$(slot_field expires)" "$tries")" || warn "승인 기록을 못 남겼어요" "Could not record the approval attempt"
    warn "승인 코드가 맞지 않아요" "The approval code is not right"
  fi
}

approve_run() { # 승인된 작업을 실행해요: 승인 칸의 사본을 다시 검사하고, 칸을 비운 뒤에 실행해요
  if ! { job_parse "$SLOT_JOB" && job_args_ok && token_ok; }; then
    cancel_slot "$(L "승인 칸의 작업을 다시 검사하지 못해서 취소했어요" "Cancelled: the job waiting for approval could not be checked again")"; return 1
  fi
  clear_slot
  run_job
}

approve_one() { # approve_one 경로 : 승인 코드 파일 하나를 받아요. 칸의 작업 번호와 맞고 코드가 맞을 때만 실행해요
  local src="$1" name id dst copy code lines
  name=$(basename -- "$src")
  printf '%s' "$name" | grep -Eq '^[0-9a-f-]{36}\.approve$' || return 1
  id=${name%.approve}
  dst="$JOBS/work/$name"
  mv -T -- "$src" "$dst" || return 1                    # 루트만 쓰는 work/ 로 옮긴 뒤에 읽어요 (API 가 바꿔치기 못 해요). -T: 남은 폴더 안으로 들어가지 않아요
  copy=$(mktemp "$JOBS/work/copy.XXXXXX") || { rm -rf -- "$dst"; return 1; }
  if ! copy_small "$dst" "$copy" "$APPROVE_MAX_BYTES"; then rm -rf -- "$dst"; rm -f -- "$copy"; return 1; fi  # API 가 만든 폴더여도 지워요
  rm -f -- "$dst"
  if approval_locked; then rm -f -- "$copy"; warn "틀린 승인 코드가 많아서 승인이 잠겨 있어요 (1시간 뒤에 풀려요)" "Approval is locked after too many wrong codes (it unlocks in an hour)"; return 1; fi
  if ! slot_is "$id"; then rm -f -- "$copy"; warn "승인 칸에 없는 작업이에요: $id" "That job is not waiting for approval: $id"; return 1; fi
  code=$(sed -n 's/^code=\([0-9]\{6\}\)$/\1/p' "$copy" | head -n1)
  lines=$(grep -c '' "$copy" || true)
  rm -f -- "$copy"
  if [ "$lines" = 1 ] && [ -n "$code" ] && verify_code "$code"; then
    approve_run
  else
    slot_try_fail
  fi
}

approval_enroll() { # 승인 코드를 처음 한 번만 만들어요 (이미 있으면 실패). 사장님 계정 번호와 인증 앱 주소를 남겨요
  local secret
  # shellcheck disable=SC2015 # the fallback is meant to run when either test fails
  [ ! -e "$APPROVAL_KEY" ] && [ ! -L "$APPROVAL_KEY" ] || { JOB_WHY="$(L "이미 서버 승인 코드가 있어요" "A server approval code already exists")"; warn "$JOB_WHY"; return 1; }
  secret=$(head -c 20 /dev/urandom | base32 | tr -d '=\n')
  [ "${#secret}" = 32 ] || return 1
  write_file "$OWNER_FILE" "$(printf '{"staff_id":"%s"}' "$JOB_ARG")" || return 1
  (umask 077; printf '%s\n' "$secret" > "$APPROVAL_KEY") || return 1
  local issuer; issuer=$(approval_issuer)
  printf 'otpauth://totp/%s:server?secret=%s&issuer=%s&digits=6&period=30\n' "$issuer" "$secret" "$issuer" | out_publish "$JOB_TOKEN"
}

# ---- 실행 (고정 명령만) ----
run_cli() { # run_cli 인자... : 관리 명령을 --yes 로, 입력 없이, 시간 제한을 걸어 실행해요 (종료 코드를 그대로 돌려줘요)
  local pre=() limit="$RUN_TIMEOUT"
  case "$1" in update|channel|rollback|backup|edition) limit="$UPDATE_RUN_TIMEOUT" ;; esac # 먼저 백업하는 명령: 중간에 끊기면 실패로 남아요
  # setsid 는 리눅스 서버에 있어요. 없는 환경(개발 PC 테스트)에서는 생략해요.
  command -v setsid >/dev/null && pre=(setsid)
  DAHAE_YES=1 "${pre[@]}" timeout "$limit" "$CLI" "$@" </dev/null >/dev/null 2>&1
}

cli_out() { # cli_out 인자... : 관리 명령의 표준 출력을 내보내요 (결과 파일로 가요)
  DAHAE_YES=1 timeout "$RUN_TIMEOUT" "$CLI" "$@" </dev/null 2>/dev/null
}

run_compose() { # run_compose 인자... : compose 명령을 설치 폴더에서 실행해요 (출력은 남기지 않아요)
  (cd "$DIR" && timeout "$RUN_TIMEOUT" docker compose --env-file .env "$@") </dev/null >/dev/null 2>&1
}

run_out() { # run_out 인자... : compose 명령을 설치 폴더에서 실행하고 출력을 내보내요
  (cd "$DIR" && timeout "$RUN_TIMEOUT" docker compose --env-file .env "$@") </dev/null 2>/dev/null
}

out_publish() { # out_publish 토큰 : 표준 입력을 out/<토큰> 으로 남겨요 (임시 파일을 거쳐 한 번에 바꿔요)
  local tmp
  tmp=$(mktemp "$JOBS/out/.tmp.XXXXXX") || return 1
  if cat > "$tmp" && chmod 0644 -- "$tmp" && mv -fT -- "$tmp" "$JOBS/out/$1"; then return 0; fi
  rm -f -- "$tmp"; return 1
}

mask_log() { # 로그에서 토큰·비밀번호·접속 주소의 암호·설정 값·설정 코드를 가려요
  sed -E \
    -e 's#(Bearer[[:space:]]+)[A-Za-z0-9._~+=/-]+#\1[가려짐]#g' \
    -e 's#((Basic|Token)[[:space:]]+)[A-Za-z0-9._~+=/-]+#\1[가려짐]#gI' \
    -e 's/((Set-)?Cookie:[[:space:]]*).*/\1[가려짐]/gI' \
    -e 's/eyJ[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+/[가려짐]/g' \
    -e 's/[a-z]+_(sk|ck)_[A-Za-z0-9]+/[가려짐]/g' \
    -e 's#(://[^:/[:space:]]+:)[^@/[:space:]]+@#\1[가려짐]@#g' \
    -e 's/("?(token|secret|password|key)"?[[:space:]]*[:=][[:space:]]*"?)[^"[:space:]}]+/\1[가려짐]/gI' \
    -e 's/([A-Za-z0-9_]*_KEY:)[[:space:]]*.*/\1 [가려짐]/g' \
    -e 's/\b[A-HJ-KM-NP-Z2-9]{4}-[A-HJ-KM-NP-Z2-9]{4}-[A-HJ-KM-NP-Z2-9]{4}\b/[가려짐]/g' \
    -e 's/((setup|code)[^[:space:]]*[[:space:]:=]+)[2-9A-HJ-KM-NP-Z]{12}\b/\1[가려짐]/gI' \
    -e 's/\b01[016-9][0-9]{7,8}\b/[가려짐]/g' \
    -e 's/\b0[0-9]{1,2}[-. ][0-9]{3,4}[-. ][0-9]{4}\b/[가려짐]/g' \
    | if [ "$UI_LANG" = ko ]; then cat; else sed 's/\[가려짐\]/[redacted]/g'; fi
}

logs_job() { # 서비스 로그의 끝부분을 가려서 out/<토큰> 에 남겨요
  run_out logs --no-color --tail "${JOB_ARG#*:}" "${JOB_ARG%%:*}" | mask_log | out_publish "$JOB_TOKEN"
}

update_tag() { # 승인 받은 버전 올리기: 성공하면 설치 기록에 남겨 다음부터 낮추지 못하게 해요
  local rc=0
  run_cli update "$JOB_ARG" || rc=$?
  if [ "$rc" = 0 ]; then printf '%s\n' "$JOB_ARG" >> "$HOST_DIR/version-history" || warn "버전 기록을 못 남겼어요" "Could not record the version history"; fi
  return "$rc"
}

server_ip() { # server_ip 4|6 : 이 서버의 공개 IPv4·IPv6 를 두 곳에 물어봐요 (답이 다르면 실패해요)
  local fam="$1" a b
  a=$(curl -fsS -"$fam" --max-time 5 https://api.ipify.org 2>/dev/null) || return 1
  b=$(curl -fsS -"$fam" --max-time 5 https://icanhazip.com 2>/dev/null) || return 1
  [ "$a" = "$b" ] || return 1
  if [ "$fam" = 4 ]; then printf '%s' "$a" | grep -Eq '^([0-9]{1,3}\.){3}[0-9]{1,3}$' || return 1
  else printf '%s' "$a" | grep -Eq '^[0-9A-Fa-f:]{3,45}$' && printf '%s' "$a" | grep -q ':' || return 1; fi
  printf '%s' "$a"
}

json_list() { awk 'NF { printf "%s\"%s\"", (n++ ? "," : ""), $1 }'; } # 줄마다 값 하나를 JSON 배열 안에 넣어요

domain_check() { # 도메인이 이 서버를 가리키는지 봐요 (서버 IP 는 이 서버가 직접 물어봐요). A 는 이 서버의 IPv4 여야 하고, AAAA 는 없어야 해요
  local ip a aaaa a_ok=false aaaa_ok=false
  ip=$(server_ip 4) || { warn "서버 IP 를 확인하지 못했어요" "Could not find the server IP"; return 1; }
  a=$(getent ahostsv4 "$JOB_ARG" 2>/dev/null | awk '{ print $1 }' | grep -E "$IP_CHARS_RE" | sort -u || true)
  aaaa=$(getent ahostsv6 "$JOB_ARG" 2>/dev/null | awk '$1 ~ /:/ && $1 !~ /^::ffff:/ { print $1 }' | grep -E "$IP_CHARS_RE" | sort -u || true)
  grep -qxF "$ip" <<< "$a" && a_ok=true
  # AAAA 는 이 서버 주소여도 지워야 해요: IPv6 손님이 모두 도커 게이트웨이 주소로 보여 로그인 제한을 함께 받아요
  [ -n "$aaaa" ] || aaaa_ok=true
  printf '{"domain":"%s","server_ip":"%s","a":[%s],"aaaa":[%s],"match":%s,"aaaa_ok":%s}\n' \
    "$JOB_ARG" "$ip" "$(json_list <<< "$a")" "$(json_list <<< "$aaaa")" \
    "$([ "$a_ok" = true ] && [ "$aaaa_ok" = true ] && echo true || echo false)" "$aaaa_ok" | out_publish "$JOB_TOKEN"
}

offsite_list() { cli_out restore-offsite | mask_log | out_publish "$JOB_TOKEN"; } # 외부 백업 목록을 out/<토큰> 에 남겨요

keys_backup_job() { # 비밀번호(16진수)로 잠근 비밀 키 사본을 만들고, 그 파일을 base64 로 out/<토큰> 에 남겨요 (콘솔이 한 번만 내려받아요)
  local pass mark f
  pass=$(printf '%s' "$JOB_ARG" | sed 's/../\\x&/g')
  { pass=$(printf '%b' "$pass"); } 2>/dev/null
  # NUL 이나 끝의 줄바꿈은 위에서 사라져요: 길이가 다르면 받은 비밀번호와 다르니 멈춰요
  [ "$(LC_ALL=C; printf '%s' "${#pass}")" -eq $(( ${#JOB_ARG} / 2 )) ] || { JOB_WHY="$(L "비밀번호에 쓸 수 없는 글자가 있어요" "The password has characters that cannot be used")"; return 1; }
  mark=$(mktemp "$JOBS/work/keys.XXXXXX") || return 1
  DAHAE_KEYS_PASSPHRASE="$pass" run_cli keys-backup || { rm -f -- "$mark"; return 1; }
  f=$(find "$DIR/backups" -maxdepth 1 -type f -name 'keys-*.env.enc' -newer "$mark" 2>/dev/null | sort | tail -n1)
  rm -f -- "$mark"
  [ -n "$f" ] || { JOB_WHY="$(L "비밀 키 사본 파일을 찾지 못했어요" "Could not find the secret key copy")"; return 1; }
  base64 -w0 -- "$f" | out_publish "$JOB_TOKEN"
}

edition_name() { local e; e=$(env_val EDITION); printf '%s' "${e:-dahae}"; } # EDITION 이 없으면 다해 판이에요

word_or_unknown() { # 값이 글자·숫자·.-_ 만 아니면 unknown 으로 바꿔요 (host.json 에 그대로 들어가요)
  case "$1" in ''|*[!A-Za-z0-9._-]*) printf 'unknown' ;; *) printf '%s' "$1" ;; esac
}

next_update() { # 다음 자동 업데이트 시각을 JSON 값으로 (예약이 꺼져 있거나 알 수 없으면 null)
  local spec day time d
  spec=$(cat -- "$DIR/update-schedule" 2>/dev/null || echo mon@04:00)
  printf '%s' "$spec" | grep -Eq "$SCHEDULE_RE" || { echo null; return; }
  [ "$spec" != off ] || { echo null; return; }
  day=${spec%@*}; time=${spec#*@}
  d=$(date -d "next $day" +%F 2>/dev/null) || { echo null; return; }
  printf '"%s"' "$(date -d "$d $time" -Iseconds)"
}

f2b_count() { # f2b_count 항목이름 : fail2ban status 출력(표준 입력)에서 "항목이름: 숫자" 줄의 숫자를 읽어요 (없으면 0)
  awk -F: -v k="$1" 'index($0, k) { n = $2; gsub(/[^0-9]/, "", n); print n + 0; f = 1; exit } END { if (!f) print 0 }'
}

ssh_counts() { # ssh_counts : sshd 감옥의 실패 로그인 누계와 지금 차단 중인 주소 수 (fail2ban 이 없으면 null)
  local st
  st=$(fail2ban-client status sshd 2>/dev/null) || { echo "null null"; return; }
  printf '%s\n' "$st" | f2b_count 'Total failed' | tr '\n' ' '
  printf '%s\n' "$st" | f2b_count 'Currently banned'
}

ssh_alert() { # ssh_alert 차단 수 : 차단 중인 주소가 전보다 늘었을 때만 알려요 (같은 수면 다시 알리지 않아요). 알림이 실패하면 다음 점검에 다시 알려요
  local now="$1" last=0
  case "$now" in ''|*[!0-9]*) return 0 ;; esac
  last=$(cat -- "$HOST_DIR/ssh-banned.last" 2>/dev/null) || last=0
  case "$last" in ''|*[!0-9]*) last=0 ;; esac
  if [ "$now" -le "$last" ]; then write_file "$HOST_DIR/ssh-banned.last" "$now" || warn "SSH 차단 기록을 못 남겼어요" "Could not record the SSH ban"; return 0; fi
  if run_cli alert ssh "$now"; then write_file "$HOST_DIR/ssh-banned.last" "$now" || warn "SSH 차단 기록을 못 남겼어요" "Could not record the SSH ban"
  else warn "SSH 차단 알림을 보내지 못했어요" "Could not send the SSH ban alert"; fi
}

host_refresh() { # 호스트 정보 파일(host.json): 확인 시각, 채널, 버전, 태그 고정 여부, 필요한 관리 명령 판, 다음 자동 업데이트, SSH 실패 로그인 수
  local failed banned pinned=true
  read -r failed banned <<< "$(ssh_counts)"
  ssh_alert "$banned"
  case "$(env_val VERSION)" in stable|beta|'') pinned=false ;; esac # 고정: 'dahae update 태그' 뒤로 채널 대신 그 태그예요 (자동 업데이트가 채널로 되돌려요)
  write_file "$HOST_DIR/host.json" "$(printf '{"checked":"%s","edition":"%s","channel":"%s","version":"%s","pinned":%s,"min_cli":%s,"next_update":%s,"ssh_failed":%s,"ssh_banned":%s}' \
    "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$(word_or_unknown "$(edition_name)")" "$(word_or_unknown "$(env_val CHANNEL)")" "$(word_or_unknown "$(env_val VERSION)")" "$pinned" \
    "$MIN_CLI_REV" "$(next_update)" "$failed" "$banned")"
}

dispatch() { # 종류에 맞는 명령 하나만 실행해요. 종료 코드를 그대로 돌려줘요
  case "$JOB_KIND" in
    status-refresh) host_refresh ;;
    backup-now) run_cli backup ;;
    update) run_cli update ;;
    update-tag) update_tag ;;
    rollback) run_cli rollback ;;
    # 건너뛰기 표시는 예약 업데이트(dahae auto-update)가 읽고 지워요
    update-skip) : > "$HOST_DIR/skip-next-update" ;;
    channel) run_cli channel "$JOB_ARG" ;;
    edition) run_cli edition "$JOB_ARG" ;; # 관리 명령이 판 표·도메인·채널 버전·서명을 다시 확인하고, 실패하면 이전 판 그대로예요
    schedule) run_cli update-schedule "$JOB_ARG" ;;
    restart)
      if [ "$JOB_ARG" = all ]; then run_compose restart; else run_compose restart "$JOB_ARG"; fi ;;
    heartbeat) run_cli heartbeat "$JOB_ARG" ;;
    logs) logs_job ;;
    offsite-list) offsite_list ;;
    domain-check) domain_check ;;
    domain-set) run_cli domain "$JOB_ARG" ;; # DNS 를 다시 보고, 새 주소가 응답하지 않으면 .env 를 되돌려요 (종료 코드 3)
    host-approval-enroll) approval_enroll ;;
    keys-backup) keys_backup_job ;;
    keys-confirm) run_cli keys-confirm ;; # API 가 사장님의 한 번뿐인 내려받기 뒤에 넣어요
  esac
}

fail_reason() { # fail_reason 종료코드 : 도메인 바꾸기가 끝나지 못한 이유 (관리 명령의 출력은 버려서, 종료 코드로 정해요)
  case "$JOB_KIND:$1" in
    domain-set:"$RC_ROLLED_BACK") printf '%s\n' "$(L "새 주소가 5분 안에 응답하지 않아 예전 도메인으로 되돌렸어요 (DNS·방화벽 80/443 확인)" "The new address did not answer within 5 minutes, so the old domain was put back (check DNS and firewall ports 80/443)")" ;;
    rollback:"$RC_PAYOUTS_IN_DOUBT") printf '%s\n' "$(L "토스 결과를 기다리는 정산이 있어서 되돌리지 않았어요. 콘솔 [정산]에서 상태 확인으로 정리한 뒤 다시 해 주세요" "Not rolled back: payouts are waiting for a Toss result. Settle them with the status check in the console's [Payouts], then try again")" ;;
    update:"$RC_TOOLS_STALE"|update-tag:"$RC_TOOLS_STALE"|channel:"$RC_TOOLS_STALE") printf '%s\n' "$(L "새 버전으로 바꿨고 정상이에요. 관리 도구만 바꾸지 못했어요: 설치 줄을 한 번 다시 실행해 주세요 (안내서 10 C-5)" "Switched to the new version and it is healthy. Only the management tools did not switch: run the install line once more (guide 10 C-5)")" ;;
    edition:"$RC_ROLLED_BACK") printf '%s\n' "$(L "새 판이 응답하지 않아 되돌렸어요. 지금 판 그대로예요 (데이터도 그대로예요)" "The new edition did not answer, so it was rolled back. The current edition stays (data too)")" ;;
    # 셸 없이 고쳐요: '지금 업데이트' 는 같은 이미지에서 관리 도구만 다시 받아요 (update:5 의 '설치 줄 다시 실행' 이 아니에요)
    edition:"$RC_TOOLS_STALE") Lf "%s 로 바꿨고 정상이에요. 관리 도구는 '지금 업데이트' 를 한 번 눌러 주세요\n" "Switched to %s and it is healthy. For the management tools, press 'Update now' once\n" "$JOB_ARG" ;;
    edition:*) printf '%s\n' "$(L "판을 바꾸지 못했어요. 지금 판 그대로예요. 새 판이 아직 나오지 않았거나 서명을 확인하지 못했을 수 있어요: 'dahae logs' 를 개발자에게 보여 주세요" "The edition did not change. The current edition stays. The new edition may not be out yet, or its signature could not be checked: show 'dahae logs' to the developer")" ;;
    rollback:"$RC_TOOLS_STALE") printf '%s\n' "$(L "이전 버전으로 되돌렸고 정상이에요. 관리 도구만 되돌리지 못했어요: 설치 줄을 한 번 다시 실행해 주세요 (안내서 10 C-5)" "Rolled back to the previous version and it is healthy. Only the management tools did not roll back: run the install line once more (guide 10 C-5)")" ;;
    rollback:"$RC_NO_PREVIOUS") printf '%s\n' "$(L "되돌릴 이전 버전이 없어요 (업데이트를 한 번 한 뒤에 쓸 수 있어요). 지금 버전 그대로예요" "There is no previous version to roll back to (available after one update). The current version stays")" ;;
    rollback:*) printf '%s\n' "$(L "되돌리지 못했어요. 시스템 상태를 확인하고 'dahae logs' 를 개발자에게 보여 주세요" "Could not roll back. Check the system status and show 'dahae logs' to the developer")" ;;
    domain-set:*) printf '%s\n' "$(L "도메인을 바꾸지 못했어요: 새 도메인 A 레코드가 이 서버를 가리키는지, 방화벽(80·443)이 열려 있는지 확인하세요. 지금 서비스는 그대로예요" "Could not change the domain: check that the new domain's A record points to this server and the firewall (80, 443) is open. The service stays as it is")" ;;
  esac
}

run_job() { # 작업 하나를 실행하고 결과(완료·되돌림·실패)를 상태에 남겨요 (잠금 안에서 한 번만 받은 작업이라, 기록이 실패해도 실행해요)
  local rc=0 why
  JOB_RUNNING=1; JOB_RAN=1; JOB_WHY=""
  set_state running || warn "진행 상태를 못 남겼어요" "Could not record the running state"
  say_step "▶" "$JOB_KIND"
  if dispatch; then rc=0; else rc=$?; fi
  case "$rc" in
    0) say_step "✔" "$(L "완료" "Done")"; set_state ok || warn "완료 상태를 못 남겼어요" "Could not record the done state" ;;
    "$RC_ROLLED_BACK") why=$(fail_reason "$rc"); say_step "!" "${why:-$(L "이전 버전으로 되돌렸어요" "Rolled back to the previous version")}"; set_state rolled_back "$why" || warn "되돌림 상태를 못 남겼어요" "Could not record the rolled-back state" ;;
    *) why=${JOB_WHY:-$(fail_reason "$rc")}; say_step "✘" "${why:-$(L "실패" "Failed")}"; set_state failed "$why" || warn "실패 상태를 못 남겼어요" "Could not record the failed state" ;;
  esac
  JOB_RUNNING=""
}

abort_job() { # 실행 도중 끝나면(신호 등) 그 작업을 실패로 남겨요
  if [ -n "$JOB_RUNNING" ]; then set_state failed 2>/dev/null || true; fi
}

dir_ok() { # dir_ok 폴더 : 심볼릭 링크가 아니고, 관리자 소유이며, 그룹·다른 사용자가 쓸 수 없어야 해요
  [ -d "$1" ] && [ ! -L "$1" ] || return 1
  [ "$(stat -c %u -- "$1")" = "$OWNER_UID" ] || return 1
  [ $((0$(stat -c %a -- "$1") & 022)) -eq 0 ]
}

dirs_ok() { dir_ok "$HOST_DIR" && dir_ok "$JOBS/status" && dir_ok "$JOBS/work" && dir_ok "$JOBS/work/done" && dir_ok "$JOBS/public" && dir_ok "$JOBS/out"; }

sweep_work() { # 예전 실행이 중간에 끝나서 남긴 작업 파일과 사본을 치워요 (잠금 안에서만 불러요)
  rm -rf -- "$JOBS"/work/*.job "$JOBS"/work/*.approve 2>/dev/null || true  # 폴더로 남은 것도 지워요 (링크는 따라가지 않아요)
  rm -f -- "$JOBS"/work/copy.* 2>/dev/null || true
}

recover_interrupted() { # 실행 중에 꺼져서 running 으로 남은 작업은 중단으로 바꿔요 (잠금을 잡은 지금 실행 중인 작업은 없어요)
  local f id
  for f in "$JOBS"/status/*.json; do
    # shellcheck disable=SC2015 # the fallback is meant to run when either test fails
    [ -f "$f" ] && [ ! -L "$f" ] || continue
    grep -q '"state":"running"' "$f" || continue
    id=$(basename -- "$f" .json)
    write_file "$f" "$(sed 's/"state":"running"/"state":"failed"/' "$f")" || { warn "중단된 작업을 못 고쳤어요: $id" "Could not fix the interrupted job: $id"; continue; }
    # shellcheck disable=SC2015 # the fallback is meant to run when either test fails
    [ ! -L "$JOBS/status/$id.log" ] && printf '✘ %s\n' "$(L "중단됨 (서버가 실행 중에 다시 시작됐어요)" "Interrupted (the server restarted while it was running)")" >> "$JOBS/status/$id.log" 2>/dev/null || true
  done
}

prune_old() { # 오래된 기록을 지워요 (상태·단계 30일, 작업 번호 1일, 공개 진행 파일·결과 파일 10분)
  find "$JOBS/status" -maxdepth 1 -type f \( -name '*.json' -o -name '*.log' \) -mtime +"$STATUS_KEEP_DAYS" -delete 2>/dev/null || true
  find "$JOBS/work/done" -maxdepth 1 -type f -mmin +"$LEDGER_KEEP_MIN" -delete 2>/dev/null || true
  find "$JOBS/public" -maxdepth 1 -type f -name '*.json' -mmin +"$PROGRESS_KEEP_MIN" -delete 2>/dev/null || true
  find "$JOBS/out" -maxdepth 1 -type f -mmin +"$OUT_KEEP_MIN" -delete 2>/dev/null || true
}

# ---- 흐름 ----
reject_job() { # reject_job 번호 [이유] : 검사에 실패한 작업은 상태를 rejected 로 두고 치워요. 이유는 이 파일의 고정 문장만 받아요
  local id="$1" dst="$JOBS/status/$1.json" step=""
  [ -z "${2:-}" ] || step=$(printf ',"step":"%s"' "$2")
  # 이미 상태가 있는 번호(예전 작업의 재전송)는 덮어쓰지 않아요. 끊어진 링크도 따라가지 않아요
  if printf '%s' "$id" | grep -Eq '^[0-9a-f-]{36}$' && [ ! -e "$dst" ] && [ ! -L "$dst" ]; then
    printf '{"id":"%s","kind":"unknown","state":"rejected"%s}\n' "$id" "$step" > "$dst" || warn "거부 기록을 못 했어요" "Could not record the refusal"
  fi
  warn "작업을 거부했어요: $id" "Job refused: $id"
}

intake_check() { # intake_check 사본 번호 : 파일 내용과 번호를 검사해요 (성공하면 JOB_* 가 채워져요)
  job_parse "$1" && [ "$JOB_ID" = "$2" ] && job_args_ok && token_ok && id_fresh "$2"
}

intake_one() { # intake_one 경로 : 작업 파일 하나를 규칙대로 받아요 (승인이 필요하면 승인 칸에 두고, 아니면 바로 실행해요)
  local src="$1" name id dst copy
  name=$(basename -- "$src")
  printf '%s' "$name" | grep -Eq '^[0-9a-f-]{36}\.job$' || return 1
  id=${name%.job}
  dst="$JOBS/work/$name"
  mv -T -- "$src" "$dst" || return 1                    # 같은 파일 시스템 안의 이동이라 원자적이에요. -T: 남은 폴더 안으로 들어가지 않아요
  copy=$(mktemp "$JOBS/work/copy.XXXXXX") || return 1
  if job_copy "$dst" "$copy" && intake_check "$copy" "$id"; then
    rm -f -- "$dst"
    if ! ledger_take "$id"; then rm -f -- "$copy"; warn "같은 작업이 이미 있어요: $id" "The same job already exists: $id"; return 0; fi
    if is_high_kind "$JOB_KIND"; then hold_for_approval "$copy"; return; fi
    rm -f -- "$copy"; run_job
  else
    rm -f -- "$copy"; rm -rf -- "$dst"                  # API 가 만든 폴더여도 지워요
    reject_job "$id"
  fi
}

intake_all() { # 승인 코드를 먼저 봐요 (30초 단위라 기다리면 맞지 않아요). 작업을 하나 돌리면 나머지는 다음 실행(타이머·폴더 감시)이 받아요
  local f
  JOB_RAN=""
  for f in "$JOBS"/inbox/*.approve; do
    [ -z "$JOB_RAN" ] || return 0
    [ -e "$f" ] || continue
    approve_one "$f" || warn "건너뛰었어요: $(basename -- "$f")" "Skipped: $(basename -- "$f")"
  done
  for f in "$JOBS"/inbox/*.job; do
    [ -z "$JOB_RAN" ] || return 0
    [ -e "$f" ] || continue
    intake_one "$f" || warn "건너뛰었어요: $(basename -- "$f")" "Skipped: $(basename -- "$f")"
  done
}

main() {
  case "${1:-}" in
    run)
      trap 'exit 143' TERM INT HUP
      trap abort_job EXIT
      # shellcheck disable=SC2015 # the fallback is meant to run when either test fails
      exec 9>"$LOCK" && flock -w "$LOCK_WAIT" 9 || die "잠금을 잡지 못했어요" "Could not take the lock"
      dirs_ok || die "작업 폴더의 주인이나 권한이 안전하지 않아요" "The job folders' owner or permissions are not safe"
      sweep_work
      recover_interrupted
      prune_old
      host_refresh || warn "호스트 정보를 못 남겼어요" "Could not record the host information"
      expire_slot
      intake_all ;;
    *) die "사용법: agent.sh run" "Usage: agent.sh run" ;;
  esac
}

if [ -z "${DAHAE_SELFTEST:-}" ]; then main "$@"; fi
