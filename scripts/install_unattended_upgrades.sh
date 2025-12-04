#!/usr/bin/env bash
set -euo pipefail

# Enable unattended security upgrades
# Run as root or via sudo: sudo bash scripts/install_unattended_upgrades.sh

echo "Installing unattended-upgrades and apt-listchanges..."
apt-get update -y
apt-get install -y unattended-upgrades apt-listchanges

echo "Enabling unattended-upgrades via dpkg-reconfigure (non-interactive)..."
DEBIAN_FRONTEND=noninteractive dpkg-reconfigure --frontend=noninteractive unattended-upgrades || true

cat > /etc/apt/apt.conf.d/20auto-upgrades <<'EOF'
APT::Periodic::Update-Package-Lists "1";
APT::Periodic::Download-Upgradeable-Packages "1";
APT::Periodic::AutocleanInterval "7";
APT::Periodic::Unattended-Upgrade "1";
EOF

systemctl enable --now unattended-upgrades || true

echo "Unattended upgrades enabled. Check logs at /var/log/unattended-upgrades/";
