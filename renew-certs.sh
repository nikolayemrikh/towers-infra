#!/bin/sh
set -e
DIR=$(cd "$(dirname "$0")" && pwd)

certbot renew --quiet \
  --config-dir "$DIR/certbot/conf" \
  --work-dir /tmp/certbot-work \
  --logs-dir /tmp/certbot-logs \
  --deploy-hook "docker compose -f $DIR/docker-compose.yml restart nginx-proxy turn"
