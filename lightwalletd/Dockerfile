# Builds lightwalletd from the official source at a pinned tag.
# Verified from the lightwalletd README: needs a recent Go; `make` builds it. Check the README for the Go version.
ARG GO_IMAGE=golang:1
FROM ${GO_IMAGE} AS build
ARG LWD_VERSION=v0.7.0
RUN git clone --depth 1 --branch ${LWD_VERSION} https://github.com/zcash/lightwalletd /src
WORKDIR /src
RUN make && install -m 0755 lightwalletd /usr/local/bin/lightwalletd

FROM debian:stable-slim
RUN useradd --system --uid 10002 --create-home lwd && mkdir -p /var/lib/lightwalletd/db && chown -R lwd /var/lib/lightwalletd
COPY --from=build /usr/local/bin/lightwalletd /usr/local/bin/lightwalletd
USER lwd
ENTRYPOINT ["/usr/local/bin/lightwalletd"]
