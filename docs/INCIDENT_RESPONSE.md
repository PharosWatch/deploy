# Incident response plan

**Severity**
- SEV1: an endpoint is down or more than 10 blocks behind in any region, or data is wrong.
- SEV2: slow responses, one region degraded while failover works.
- SEV3: cosmetic or monitoring-only issues.

**Steps**
1. Detect: the monitor marks an endpoint unhealthy, or a user reports a problem.
2. Triage within 15 minutes: is it Zebra, lightwalletd, Caddy, the host or the network? Check logs and `GetLightdInfo`.
3. Contain: remove the bad region from DNS or the load balancer; keep healthy regions serving.
4. Fix: restart, roll back to the last pinned version, or restore a snapshot.
5. Communicate: post status on the public status page and the Zcash forum thread; say what is affected and when the next update comes.
6. Review within 5 days: write a short, public post-mortem with the cause and the change that prevents a repeat.

**Common cases**
- Not syncing after a network upgrade: wrong version. Upgrade Zebra and lightwalletd (NU8 needed Zebra 8.0.0+ and lightwalletd v0.7.0+).
- Node stuck: check peers and disk space, restart, then restore if the state is corrupt.
- Certificate failure: check Caddy logs and DNS.
