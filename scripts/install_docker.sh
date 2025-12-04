#!/usr/bin/env bash
set -euo pipefail

# Installs Docker Engine and the Docker Compose plugin on Debian/Ubuntu
# Run as root or via sudo: sudo bash scripts/install_docker.sh

if [ "${DEBUG:-}" = "1" ]; then
  set -x
fi

echo "Updating apt and installing prerequisites..."
apt-get update -y
apt-get install -y ca-certificates curl gnupg lsb-release

echo "Adding Docker official GPG key and repository..."
install -m0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg
chmod a+r /etc/apt/keyrings/docker.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" \
  | tee /etc/apt/sources.list.d/docker.list > /dev/null

apt-get update -y
echo "Installing docker packages..."
apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "Enabling and starting docker service..."
systemctl enable docker --now

# If a deploy user is provided, add them to docker group
DEPLOY_USER="${DEPLOY_USER:-deployuser}"
if id -u "$DEPLOY_USER" >/dev/null 2>&1; then
  echo "Adding $DEPLOY_USER to docker group"
  usermod -aG docker "$DEPLOY_USER" || true
fi

echo "Docker installation complete. Verify with: docker --version && docker compose version"
