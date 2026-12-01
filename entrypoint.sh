#!/bin/sh
# Build the xray config from environment variables, then run xray.
# Required env: UUID
# Optional env: WS_PATH (default /ws), PORT or SERVER_PORT (default 3000)
set -e

PORT="${PORT:-${SERVER_PORT:-3000}}"
UUID="${UUID:?UUID env var is required}"
WS_PATH="${WS_PATH:-/ws}"

mkdir -p /usr/local/etc/xray
cat > /usr/local/etc/xray/config.json <<EOF
{
  "log": { "loglevel": "warning" },
  "inbounds": [
    {
      "listen": "0.0.0.0",
      "port": ${PORT},
      "protocol": "vless",
      "settings": {
        "clients": [ { "id": "${UUID}" } ],
        "decryption": "none"
      },
      "streamSettings": {
        "network": "ws",
        "wsSettings": { "path": "${WS_PATH}" }
      },
      "sniffing": {
        "enabled": true,
        "destOverride": ["http", "tls"]
      }
    }
  ],
  "outbounds": [
    { "protocol": "freedom", "tag": "direct" }
  ]
}
EOF

exec xray run -config /usr/local/etc/xray/config.json
