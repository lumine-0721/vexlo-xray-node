#!/bin/sh
set -e

# Crane Cloud supplies configuration through environment variables.
# UUID and WS_PATH are required (per-node secrets, see node.json);
# PORT defaults to 8080.
PORT="${PORT:-8080}"

if [ -z "${UUID:-}" ]; then
  echo "ERROR: UUID environment variable is not set (required)" >&2
  exit 1
fi

if [ -z "${WS_PATH:-}" ]; then
  echo "ERROR: WS_PATH environment variable is not set (required)" >&2
  exit 1
fi

TEMPLATE="/usr/local/etc/xray/config.template.json"
CONFIG="/tmp/config.json"

sed -e "s/__PORT__/${PORT}/g" \
    -e "s/__UUID__/${UUID}/g" \
    -e "s|__WS_PATH__|${WS_PATH}|g" \
    "$TEMPLATE" > "$CONFIG"

echo "Starting Xray: VLESS+WS on 0.0.0.0:${PORT}, path ${WS_PATH}"
exec /usr/local/bin/xray run -config "$CONFIG"
