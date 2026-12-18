# Security plan (per regional stack)

| Risk | Control | Status |
|------|---------|--------|
| Zebra RPC exposed | RPC listens only on the internal Docker network; port 8232 is never published; only 443/80 (Caddy) and 8233 (P2P) are public | In compose |
| Plaintext gRPC | lightwalletd runs `--no-tls-very-insecure` only on the internal network; Caddy terminates TLS with automatic certificates | In compose |
| Container breakout | `cap_drop: ALL`, `no-new-privileges`, non-root users (Zebra image drops to UID 10001; lightwalletd runs as UID 10002) | In compose |
| Abuse and floods | Provider-level DDoS protection and a host firewall limiting inbound to 80/443/8233; per-IP limit of 600 requests/min set in the Caddyfile via the caddy-ratelimit plugin (image built from `deploy/caddy/Dockerfile`; **unverified until built and tested**; tune the number against real wallet traffic) | Written, untested |
| Stale software | Pin versions (`zfnd/zebra:8.0.1`, lightwalletd `v0.7.0`); upgrade within the support window (see OPERATIONS.md) | Process |
| Disk or node loss | Snapshot the Zebra cache and lightwalletd db volumes; test a restore each quarter | To do |
| Leaked access | SSH keys only, no passwords, no shared accounts, secrets kept out of git (`.env` is ignored) | Process |
| Silent failure | The monitor probes each public endpoint every 30 s and keeps a public uptime record | Built |

## Tests to run before asking for the full grant
- Load test with many concurrent gRPC streams against a staging stack.
- A written penetration-test scope (external review) once one region is public.
- A disaster-recovery drill: destroy a stack, restore from snapshot, record the time taken.
