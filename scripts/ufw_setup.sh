#!/usr/bin/env bash
set -euo pipefail

# Configure UFW: allow SSH, HTTP, HTTPS and the Activepieces ports 3000 and 8000
# Run as root or via sudo: sudo bash scripts/ufw_setup.sh

echo "Installing ufw if needed..."
apt-get update -y
apt-get install -y ufw

echo "Resetting UFW to defaults (non-interactive)..."
ufw --force reset

echo "Setting default policies..."
ufw default deny incoming
ufw default allow outgoing

echo "Allowing OpenSSH and application ports..."
ufw allow OpenSSH
ufw allow 80/tcp
ufw allow 443/tcp
ufw allow 3000/tcp
ufw allow 8000/tcp

echo "Enabling UFW..."
ufw --force enable

echo "UFW status:"
ufw status verbose
