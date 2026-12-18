# Launch checklist

## Before posting to the forum
- [ ] Fill the bracketed items in `FORUM_POST.md` (name, country, GitHub, real experience)
- [ ] Fill `BUDGET.md` with real provider quotes
- [ ] Push the repo to GitHub (MIT license is included)
- [ ] Confirm in the forum thread that the RFP is still open and whether lightwalletd, Zaino or both are wanted

## Before claiming anything works
- [ ] Build the images on a machine with Docker (`docker compose build`) and fix any build errors, especially `deploy/caddy/Dockerfile` and the Go version in `deploy/lightwalletd/Dockerfile`
- [ ] Bring up one TESTNET stack, wait for sync, and run `GetLightdInfo` through Caddy
- [ ] Point the monitor at it and let it run at least 14 days
- [ ] Record disk size, RAM use and sync time, and write them into OPERATIONS.md and BUDGET.md
- [ ] Tune the rate limit against real wallet traffic

## Before the grant is paid out
- [ ] Mainnet region with 30 days of uptime data
- [ ] Restore drill and written results
- [ ] External security review
