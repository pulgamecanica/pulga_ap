# Remote execution and run instructions

This file documents exact commands to run the installation and hardening scripts remotely on `pulgamecanica-serv-pt@evil-penguin.com`.

If you already have SSH access (you demonstrated you can `ssh pulgamecanica-serv-pt@evil-penguin.com`), the simplest and safest approach is to clone this repository on the server and run the scripts under a sudo-capable user.

1) Clone repo on the server (recommended)

```bash
# on your local machine
ssh pulgamecanica-serv-pt@evil-penguin.com 'sudo apt update && sudo apt install -y git && sudo rm -rf /opt/claude-code-install || true && git clone https://github.com/anthropics/claude-code.git /opt/claude-code-install && cd /opt/claude-code-install'

# then on the server, run (as a sudo user):
cd /opt/claude-code-install
sudo bash scripts/install_docker.sh
sudo bash scripts/install_unattended_upgrades.sh
sudo bash scripts/fail2ban_setup.sh
sudo bash scripts/ufw_setup.sh
sudo bash scripts/deploy_activepieces.sh
```

2) If you have the repo locally and prefer copying it to the server

```bash
# from local machine: copy repo to /tmp and run scripts there
scp -r path/to/claude-code pulgamecanica-serv-pt@evil-penguin.com:/tmp/claude-code
ssh pulgamecanica-serv-pt@evil-penguin.com
sudo bash /tmp/claude-code/scripts/install_docker.sh
sudo bash /tmp/claude-code/scripts/install_unattended_upgrades.sh
sudo bash /tmp/claude-code/scripts/fail2ban_setup.sh
sudo bash /tmp/claude-code/scripts/ufw_setup.sh
sudo bash /tmp/claude-code/scripts/deploy_activepieces.sh
```

3) One-liner (dangerous if you don't review first)

```bash
# Clone + run all scripts non-interactively (review the repo first!)
ssh pulgamecanica-serv-pt@evil-penguin.com 'sudo apt update && sudo apt install -y git && sudo rm -rf /opt/claude-code-install || true && git clone https://github.com/anthropics/claude-code.git /opt/claude-code-install && cd /opt/claude-code-install && sudo bash scripts/install_docker.sh && sudo bash scripts/install_unattended_upgrades.sh && sudo bash scripts/fail2ban_setup.sh && sudo bash scripts/ufw_setup.sh && sudo bash scripts/deploy_activepieces.sh'
```

4) Editing values before deploy

- After copying/cloning the repo, edit `/opt/activepieces/docker-compose.yml` and `/opt/activepieces/.env` to set strong `POSTGRES_PASSWORD`, `DOMAIN`, and `ADMIN_EMAIL` before running the compose stack. The `deploy_activepieces.sh` script will write an example `.env` at `/opt/activepieces/.env` if none exists.

5) If you want me to run the steps from this environment

- I can run these scripts for you from this agent, but I need one of the following:
  - A private SSH key (PEM) that can be used from this environment (paste into the chat or attach). If you provide a private key, please mark it temporary and rotate after use.
  - Alternatively, grant a temporary account/password and confirm I should connect and run the commands.

Security note: sharing private keys or passwords in chat is sensitive — prefer creating a temporary key with limited lifetime. If you prefer not to share secrets, run the commands locally and paste any failing output here; I will help debug.

6) Verification commands (run after deployment)

```bash
sudo docker ps
sudo docker compose -f /opt/activepieces/docker-compose.yml ps
sudo docker compose -f /opt/activepieces/docker-compose.yml logs -f activepieces
curl -I http://localhost:3000
# or, if proxied: curl -I https://your-domain/
```

If you'd like me to proceed now, tell me which option you prefer for access and I'll continue immediately.
