#!/bin/sh
set -e

PORT="${PORT:-8080}"
UUID="eea7f508-0e5a-4d70-a149-69dcecb35739"
CONFIG="/usr/local/etc/xray/config.json"
TEMPLATE="/usr/local/etc/xray/config.template.json"

sed -e "s/__PORT__/${PORT}/g" -e "s/__UUID__/${UUID}/g" "$TEMPLATE" > "$CONFIG"

echo "Starting Xray: VLESS+WS on 0.0.0.0:${PORT}, path /lumine-ws"
exec /usr/local/bin/xray run -config "$CONFIG"
