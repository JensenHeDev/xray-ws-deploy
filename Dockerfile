# Generic xray (VLESS + WebSocket + TLS-at-edge) image.
# No secrets in this repo/image: UUID, WS path and port are injected
# at runtime through environment variables (see entrypoint.sh).
FROM ghcr.io/xtls/xray-core:25.12.8 AS src

FROM alpine:3.20
RUN apk add --no-cache ca-certificates
COPY --from=src /usr/local/bin/xray /usr/local/bin/xray
COPY --from=src /usr/local/share/xray/ /usr/local/share/xray/
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
