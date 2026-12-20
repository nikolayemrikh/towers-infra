#!/bin/sh
set -e
DIR=$(cd "$(dirname "$0")" && pwd)

certbot renew --quiet \
  --config-dir "$DIR/certbot/conf" \
  --work-dir /tmp/certbot-work \
  --logs-dir /tmp/certbot-logs \
  --deploy-hook "cd $DIR && docker compose restart nginx-proxy turn"
