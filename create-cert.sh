#!/bin/sh
set -e
DOMAIN=${1:?usage: create-cert.sh <domain>}
DIR=$(cd "$(dirname "$0")" && pwd)

certbot certonly --webroot \
  --webroot-path="$DIR/certbot/www" \
  --config-dir "$DIR/certbot/conf" \
  --work-dir /tmp/certbot-work \
  --logs-dir /tmp/certbot-logs \
  -d "$DOMAIN" \
  --email redishko@gmail.com \
  --agree-tos --no-eff-email
