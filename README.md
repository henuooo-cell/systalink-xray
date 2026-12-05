# Systalink xray (VLESS + WS, platform-terminated TLS)

Free-tier Serverless deploy on Systalink (Dakar). nginx fronts xray:
it answers /healthz with 200 and proxies the VLESS WebSocket path
to xray on 127.0.0.1:10000. xray listens on $PORT (default 8080)
via nginx. UUID and WS path are in config.template.json.
