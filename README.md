# deploy

A reference setup for running a Zcash light-wallet server on one host with Docker Compose. Part of [PharosWatch](https://github.com/PharosWatch).

> **Status:** the images build and the stack runs end to end on a local regtest chain. It **has not been synced on mainnet or testnet**, so disk, memory and sync time are unmeasured. Do not rely on it in production yet.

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
scripts/preflight.sh     # read-only checks of settings, Docker and free disk
docker compose up -d
```

`preflight.sh` checks that the env file exists, the domain and network are set, Docker Compose is installed and there is enough free disk. The disk threshold (300 GB, change with `MIN_FREE_GB`) is a placeholder until mainnet use has been measured. It changes nothing on the host.

## Check that it works

```sh
docker compose ps                                  # all three services running
docker compose logs --tail 50 zebra lightwalletd   # sync progress and errors
lwd-conformance check your.domain:443              # from another machine
```

`lwd-conformance` comes from the [conformance](https://github.com/PharosWatch/conformance) repo. Expect failures until the node has synced and lightwalletd has built its block cache. Then add the server to your [monitor](https://github.com/PharosWatch/monitor) config.

## Smoke test

```sh
LWD_CONFORMANCE=/path/to/lwd-conformance scripts/smoke.sh
```

It builds the images, starts the stack on a private regtest chain, mines 120 blocks runs the conformance checks through Caddy's TLS on `127.0.0.1:18443` and confirms the rate limit rejects a burst, then removes its containers and volumes. It does not touch a stack you are already running.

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

A mainnet or testnet sync, certificate issue for a public domain, and the disk space needed.

## License

MIT
