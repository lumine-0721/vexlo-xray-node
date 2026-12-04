FROM alpine:3.20

# Xray binary comes from the official XTLS container image (no download step).
# Note: GHCR tags for xray-core have NO "v" prefix.
COPY --from=ghcr.io/xtls/xray-core:26.11.9 /usr/local/bin/xray /usr/local/bin/xray

RUN apk add --no-cache ca-certificates tzdata \
    && chmod +x /usr/local/bin/xray \
    && mkdir -p /usr/local/etc/xray

COPY config.template.json /usr/local/etc/xray/config.template.json
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
