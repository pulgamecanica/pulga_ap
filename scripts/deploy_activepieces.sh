#!/usr/bin/env bash
set -euo pipefail

# Deploy Activepieces using the sample docker-compose file shipped in deploy/
# Run as root or via sudo: sudo bash scripts/deploy_activepieces.sh

DEST_DIR="/opt/activepieces"
COMPOSE_SRC="$(dirname "$0")/../deploy/activepieces-docker-compose.yml"
COMPOSE_DEST="$DEST_DIR/docker-compose.yml"

echo "Creating $DEST_DIR..."
mkdir -p "$DEST_DIR"
chown root:root "$DEST_DIR"

echo "Copying sample compose to $COMPOSE_DEST"
cp "$COMPOSE_SRC" "$COMPOSE_DEST"
chmod 644 "$COMPOSE_DEST"

if [ ! -f "$DEST_DIR/.env" ]; then
  echo "Writing example .env to $DEST_DIR/.env (edit values after deploy)"
  cat > "$DEST_DIR/.env" <<'EOF'
# Example environment variables for Activepieces
POSTGRES_PASSWORD=changeme
POSTGRES_USER=ap
POSTGRES_DB=activepieces
DOMAIN=example.com
ADMIN_EMAIL=admin@example.com
EOF
  chmod 600 "$DEST_DIR/.env"
fi

echo "Launching stack with docker compose..."
docker compose -f "$COMPOSE_DEST" --env-file "$DEST_DIR/.env" up -d

echo "Deployment completed. Check containers with: docker ps"
