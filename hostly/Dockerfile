FROM alpine:3.20

# Xray-core with its config baked in: Hostly's free tier has no volumes,
# no guaranteed env vars / start command, so the image must be self-contained.
# VLESS + WebSocket inbound on port 3000, ws path /lumine-ws.
RUN apk add --no-cache curl unzip ca-certificates tzdata \
    && curl -fsSL -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/download/v25.8.3/Xray-linux-64.zip \
    && unzip -o /tmp/xray.zip xray -d /usr/local/bin/ \
    && chmod +x /usr/local/bin/xray \
    && rm /tmp/xray.zip \
    && mkdir -p /usr/local/etc/xray

COPY config.json /usr/local/etc/xray/config.json

LABEL org.opencontainers.image.source="https://github.com/lumine-0721/vexlo-xray-node"
LABEL org.opencontainers.image.description="Xray VLESS+WS node for Hostly (config baked in, port 3000)"

EXPOSE 3000

ENTRYPOINT ["/usr/local/bin/xray", "run", "-config", "/usr/local/etc/xray/config.json"]
