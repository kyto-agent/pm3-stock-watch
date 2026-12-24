#!/usr/bin/env bash
# prints IN_STOCK, OUT_OF_STOCK, or UNKNOWN
set -uo pipefail
fetch() {
  curl -sL -m 30 -H "x-no-cache: true" "https://r.jina.ai/https://square.link/u/8otFe2Eb"
}
check_once() {
  local body
  body="$(fetch)"
  if ! grep -qi "proxmobil3" <<<"$body" || ! grep -q "25.00" <<<"$body"; then
    echo "UNKNOWN"; return
  fi
  if grep -qi "out of stock" <<<"$body"; then
    echo "OUT_OF_STOCK"; return
  fi
  echo "IN_STOCK"
}

for i in 1 2 3; do
  r="$(check_once)"
  if [ "$r" = "IN_STOCK" ]; then
    # confirm once more before declaring it
    sleep 5
    r2="$(check_once)"
    if [ "$r2" = "IN_STOCK" ]; then echo "IN_STOCK"; exit 0; fi
    if [ "$r2" = "UNKNOWN" ]; then echo "UNKNOWN"; exit 0; fi
    echo "OUT_OF_STOCK"; exit 0
  elif [ "$r" = "OUT_OF_STOCK" ]; then
    echo "OUT_OF_STOCK"; exit 0
  fi
  sleep 5
done
echo "UNKNOWN"
