#!/usr/bin/env bash
set -euo pipefail

# Installs and configures a minimal fail2ban setup protecting SSH
# Run as root or via sudo: sudo bash scripts/fail2ban_setup.sh

echo "Installing fail2ban..."
apt-get update -y
apt-get install -y fail2ban

JAIL_FILE=/etc/fail2ban/jail.local
echo "Writing basic jail to $JAIL_FILE"
cat > "$JAIL_FILE" <<'EOF'
[DEFAULT]
ignoreip = 127.0.0.1/8 ::1
bantime  = 3600
findtime  = 600
maxretry = 5

[sshd]
enabled = true
port    = ssh
logpath = %(sshd_log)s
backend = systemd
EOF

echo "Restarting fail2ban service..."
systemctl restart fail2ban
systemctl enable fail2ban

echo "fail2ban status:";
fail2ban-client status
