# Caddy with a per-IP rate-limit plugin. UNVERIFIED: build once on a machine with Docker and test.
FROM caddy:2-builder AS builder
RUN xcaddy build --with github.com/mholt/caddy-ratelimit
FROM caddy:2
COPY --from=builder /usr/bin/caddy /usr/bin/caddy
