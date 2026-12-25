#!/bin/sh
# Start the stack on a private regtest chain and check it through Caddy's TLS.
# Needs Docker Compose 2.24+ and lwd-conformance (set LWD_CONFORMANCE if it is not on PATH).
set -eu
cd "$(dirname "$0")/.."
checker=${LWD_CONFORMANCE:-lwd-conformance}
command -v "$checker" >/dev/null || { echo "lwd-conformance not found: set LWD_CONFORMANCE" >&2; exit 2; }
export LWD_DOMAIN=localhost
work=$(mktemp -d)

dc() { docker compose -p pharoswatch-smoke -f docker-compose.yml -f tests/smoke.override.yml "$@"; }
cleanup() {
  status=$?
  if [ "$status" -ne 0 ]; then dc ps -a; dc logs --tail 30; fi
  dc down -v >/dev/null 2>&1 || true
  rm -rf "$work"
  exit "$status"
}
trap cleanup EXIT
trap 'exit 130' INT TERM

dc up -d --build

# retry COMMAND... for up to about two minutes
retry() {
  n=0
  until "$@" >/dev/null 2>&1; do
    n=$((n + 1))
    [ "$n" -lt 60 ] || { echo "timed out: $*" >&2; return 1; }
    sleep 2
  done
}

mine() {
  dc exec -T caddy wget -qO- --header 'Content-Type: application/json' \
    --post-data '{"jsonrpc":"2.0","id":1,"method":"generate","params":[120]}' http://zebra:8232
}
retry mine
retry dc cp caddy:/data/caddy/pki/authorities/local/root.crt "$work/root.crt"

check() {
  GRPC_DEFAULT_SSL_ROOTS_FILE_PATH="$work/root.crt" "$checker" check localhost:18443 --samples 10,100
}
retry check || true   # lightwalletd needs a moment to ingest the blocks
check

# The Caddyfile allows 600 requests per minute from one address; more must get HTTP 429.
limited=$(curl -s --cacert "$work/root.crt" -o /dev/null -w '%{http_code}\n' "https://localhost:18443/?n=[1-700]" | grep -c '^429$' || true)
[ "$limited" -gt 0 ] || { echo "FAIL  rate limit: 700 quick requests, none rejected" >&2; exit 1; }
echo "PASS  rate limit: $limited of 700 quick requests rejected with 429"
