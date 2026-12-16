#!/bin/bash
# Supabase 免費方案防暫停：呼叫一次 keepalive（極輕的唯讀查詢，不寫入、不建帳號）。
# 每天跑一次即可（GitHub Actions：.github/workflows/supabase-keepalive.yml；或任何排程服務）。
# 需要環境變數：SUPABASE_URL（例：https://xxxx.supabase.co）、SUPABASE_ANON_KEY（公開的 anon key）
set -euo pipefail
: "${SUPABASE_URL:?請設定 SUPABASE_URL}"
: "${SUPABASE_ANON_KEY:?請設定 SUPABASE_ANON_KEY}"
for attempt in 1 2 3; do
  body="$(curl -sS --max-time 20 -X POST "${SUPABASE_URL%/}/rest/v1/rpc/keepalive" \
    -H "apikey: ${SUPABASE_ANON_KEY}" \
    -H "Authorization: Bearer ${SUPABASE_ANON_KEY}" \
    -H "Content-Type: application/json" \
    -d '{}' || true)"
  if [ "$body" = '"ok"' ]; then
    echo "keepalive ok ($(date -u +%FT%TZ))"
    exit 0
  fi
  echo "attempt $attempt failed: ${body:-no response}"
  sleep 10
done
echo "::error::Supabase keepalive 失敗：專案可能已被暫停，請到 Supabase 後台確認"
exit 1
