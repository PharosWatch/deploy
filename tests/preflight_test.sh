#!/bin/sh
# Checks that preflight rejects the example settings and accepts real-looking ones.
cd "$(dirname "$0")/.." || exit 1
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
fail() { echo "test failed: $1"; exit 1; }

out=$(MIN_FREE_GB=0 scripts/preflight.sh .env.example) && fail "example env was accepted"
echo "$out" | grep -q "FAIL  LWD_DOMAIN" || fail "example domain not reported"

printf 'LWD_DOMAIN=lwd.zcash-test.net\nZEBRA_NETWORK=Testnet\n' > "$tmp"
MIN_FREE_GB=0 scripts/preflight.sh "$tmp" >/dev/null || fail "valid env was rejected"

out=$(MIN_FREE_GB=999999999 scripts/preflight.sh "$tmp") && fail "full disk was accepted"
echo "$out" | grep -q "GB free, want" || fail "disk shortage not reported"
echo "preflight tests passed"
