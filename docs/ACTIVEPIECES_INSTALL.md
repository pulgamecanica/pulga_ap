# Activepieces Installation & Security Guide

This guide shows how to install Activepieces on an Ubuntu/Debian server and apply reasonable security configuration (UFW, fail2ban, unattended-upgrades). The repository includes scripts you can run on the server to automate these steps.

Paths in this repo
- `scripts/install_docker.sh` — install Docker Engine + Compose plugin
- `scripts/ufw_setup.sh` — configure UFW to allow 22, 80, 443, 3000, 8000
- `scripts/fail2ban_setup.sh` — install and configure a basic `fail2ban` jail for SSH
- `scripts/install_unattended_upgrades.sh` — enable unattended security upgrades
- `scripts/deploy_activepieces.sh` — copy sample compose to `/opt/activepieces`, create `.env`, and start stack
- `deploy/activepieces-docker-compose.yml` — sample Docker Compose file (edit before deploy)

High level checklist
1. Ensure you have a sudo-capable user on the server (recommended: `deployuser`).
2. Point your domain to the server IP if you plan to use Let's Encrypt/TLS.
3. Upload or clone this repo to the server: `git clone <repo> /opt/claude-code-install`.
4. Run the scripts as root or via `sudo` in the order shown below.

Recommended run sequence (on the server)

```bash
# as a sudo user
sudo bash scripts/install_docker.sh
sudo bash scripts/install_unattended_upgrades.sh
sudo bash scripts/fail2ban_setup.sh
sudo bash scripts/ufw_setup.sh
sudo bash scripts/deploy_activepieces.sh
```

Important notes
- Review and edit `deploy/activepieces-docker-compose.yml` before running `deploy_activepieces.sh` to set secure passwords and environment variables.
- If you have a domain, configure DNS and obtain TLS certificates (Certbot or a reverse-proxy like Traefik). The sample compose does not run automatic Let's Encrypt.
- After initial deploy, verify containers with `sudo docker ps` and logs with `sudo docker compose -f /opt/activepieces/docker-compose.yml logs -f`.

Security recommendations
- Use a dedicated non-root `deployuser` and copy your SSH public key to `/home/deployuser/.ssh/authorized_keys`.
- Disable root SSH login by setting `PermitRootLogin no` in `/etc/ssh/sshd_config` and reloading `sshd`.
- Rotate database passwords after first run.
- Consider adding `fail2ban` rules for any exposed web endpoints and integrate monitoring/alerting.

If you want me to perform the install
- Provide one of the following (prefer temporary credentials):
  - An SSH private key that can be used from this environment (preferred for automation), or
  - A short-lived username/password and permission to connect interactively.

If you prefer to run locally and share outputs, run the commands above and paste any failing command output here; I will help troubleshoot.

-- end
