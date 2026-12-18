# deploy

A reference setup for running a Zcash light-wallet server on one host with Docker Compose. Part of [PharosWatch](https://github.com/PharosWatch).

> **Status:** the files pass `docker compose config`, but the stack **has not been run end to end**. Do not rely on it in production yet.

## What is in the stack

| Service | Role | Public ports |
|---|---|---|
| Zebra | Full node | 8233 (peer to peer) |
| lightwalletd | Serves wallets over gRPC | none |
| Caddy | TLS and per-IP rate limit | 80, 443 |

The node's RPC port is on an internal network only.

## Quick start

You need Docker with Compose and a domain that points to the host.

```sh
cp .env.example .env     # set LWD_DOMAIN
docker compose up -d
```

Then check the server with [lwd-conformance](https://github.com/PharosWatch/conformance).

## Settings

| Variable | Meaning |
|---|---|
| `LWD_DOMAIN` | Public host name (required) |
| `ZEBRA_IMAGE` | Zebra container image |
| `LWD_VERSION` | lightwalletd version to build |
| `ZEBRA_NETWORK` | `Mainnet` or `Testnet` |

## Runbooks

- [Security](docs/SECURITY.md)
- [Incident response](docs/INCIDENT_RESPONSE.md)
- [Operations](docs/OPERATIONS.md)
- [Launch checklist](docs/LAUNCH_CHECKLIST.md)

## Not yet verified

The Caddy rate-limit plugin build, the lightwalletd Dockerfile and image name, and the disk space needed.

## License

MIT
