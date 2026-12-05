#!/bin/sh
set -e
PORT=${PORT:-8080}
WSPATH=$(grep -o '"/[0-9a-f]*"' /etc/xray/config.template.json | head -1 | tr -d '"')
sed "s/__PORT__/10000/g" /etc/xray/config.template.json > /etc/xray/config.json
sed -e "s/__PORT__/${PORT}/g" -e "s|__WSPATH__|${WSPATH}|g" /etc/nginx/nginx.template.conf > /etc/nginx/nginx.conf
/usr/local/xray/xray run -c /etc/xray/config.json &
exec nginx -c /etc/nginx/nginx.conf -g 'daemon off;'
