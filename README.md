# deploy

Reference deployment for a Zcash light-wallet server: Zebra (node), lightwalletd (light-wallet protocol) and Caddy (TLS, rate limit), on one host with Docker Compose. Node RPC is on an internal network only; only ports 80, 443 and 8233 are public.

**Status: files validate (`docker compose config`), but the stack has not been run end to end yet.** Measured disk, RAM and sync time will be added after the first real run.

## Use
```sh
cp .env.example .env     # set your domain and contact address
docker compose up -d
```
Runbooks: [docs/SECURITY.md](docs/SECURITY.md), [docs/INCIDENT_RESPONSE.md](docs/INCIDENT_RESPONSE.md), [docs/OPERATIONS.md](docs/OPERATIONS.md), [docs/LAUNCH_CHECKLIST.md](docs/LAUNCH_CHECKLIST.md).

Check a running server with [lwd-conformance](https://github.com/pharoswatch/conformance).

Unverified items: the Caddy rate-limit plugin build, the lightwalletd Go version in its Dockerfile, the lightwalletd image name, and the disk size needed.
