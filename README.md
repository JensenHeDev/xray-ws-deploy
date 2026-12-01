# xray-ws-deploy

Generic xray (VLESS + WebSocket) deployment package for PaaS platforms
that terminate TLS at their edge (HTTPS domain -> container port).

The image contains no credentials. At container start, entrypoint.sh
builds the xray config from environment variables: UUID (required),
WS_PATH (default /ws), PORT / SERVER_PORT (default 3000).

Client side: VLESS + WS + TLS, server = the platform HTTPS hostname,
port 443, path = WS_PATH, id = UUID.
