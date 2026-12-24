# Operations runbook

## Versions (verified 2026-12-18)
- Zebra: use **8.0.1** (image `zfnd/zebra:8.0.1`). NU8 activated on mainnet at block 3,685,000 (the chain tip was past it on 2026-12-18).
- lightwalletd: **v0.7.0** or later. **Unverified:** earlier notes said v0.6.3 and earlier stop syncing at NU8, but two public servers on v0.5.3 and 0.4.18 were at the tip on 2026-12-18 (see FINDINGS.md). Check the lightwalletd release notes before relying on this.
- **Support window:** Zebra 8.0.0 stops after block 3,777,123 (about 19:00 UTC on 12 Jan 2027). Plan the next upgrade before then and watch the Zebra release notes for each new network upgrade.

## Bring up a stack
1. `cp deploy/.env.example deploy/.env` and set `LWD_DOMAIN`, and `ZEBRA_NETWORK` (`Testnet` first).
2. Point the domain's DNS at the host. Open only 80, 443 and 8233 on the firewall.
3. Run `scripts/preflight.sh`, then `docker compose up -d --build`. Container logs are capped at 5 files of 50 MB each.
4. Wait for Zebra to sync (long on first run; seeding from a snapshot is faster). lightwalletd builds its block cache afterwards (about an hour the first time per its docs).
5. Check: `grpcurl <domain>:443 cash.z.wallet.sdk.rpc.CompactTxStreamer/GetLightdInfo` and then add the endpoint to the monitor config.

## Upgrade
1. Read the release notes (breaking changes, support end block).
2. Change the pinned version in `.env`, `docker compose pull && docker compose up -d --build`.
3. Confirm height is advancing and the monitor shows healthy.
4. Upgrade regions one at a time, never all at once.

## Monitoring
- Run the monitor from a separate host or provider than the stack it watches, so a provider outage is visible.
- Keep at least two weeks of uptime data before presenting numbers.

## Unconfirmed items to settle on the first testnet stack
- Disk size and sync time on mainnet (not stated in the docs I read).
- Which Zebra settings, if any, are required for the address RPCs lightwalletd calls.
- Whether per-IP rate limiting is best done in Caddy (plugin) or at the provider.
