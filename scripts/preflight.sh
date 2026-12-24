#!/bin/sh
# Read-only checks before `docker compose up`. Usage: scripts/preflight.sh [env-file]
# MIN_FREE_GB is a placeholder until mainnet disk use has been measured.
env_file=${1:-.env}
min_gb=${MIN_FREE_GB:-300}
failed=0
ok()  { echo "PASS  $1"; }
bad() { echo "FAIL  $1"; failed=1; }

value() { sed -n "s/^$1=//p" "$env_file" 2>/dev/null | tail -1; }

if [ -f "$env_file" ]; then ok "env file $env_file"; else bad "env file $env_file is missing (copy .env.example)"; fi

domain=$(value LWD_DOMAIN)
case "$domain" in
  ""|*example.org|*example.com) bad "LWD_DOMAIN is not set to your own domain" ;;
  *) ok "LWD_DOMAIN=$domain" ;;
esac

network=$(value ZEBRA_NETWORK)
case "$network" in
  Mainnet|Testnet) ok "ZEBRA_NETWORK=$network" ;;
  *) bad "ZEBRA_NETWORK must be Mainnet or Testnet" ;;
esac

if docker compose version >/dev/null 2>&1; then ok "docker compose is installed"; else bad "docker compose is not installed"; fi

free_gb=$(df -Pk . | awk 'NR==2 {print int($4 / 1048576)}')
if [ "$free_gb" -ge "$min_gb" ]; then ok "${free_gb} GB free"; else bad "${free_gb} GB free, want at least ${min_gb}"; fi

exit $failed
