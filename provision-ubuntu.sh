#!/usr/bin/env bash
set -euo pipefail
[[ $(id -u) != 0 ]] || { echo 'Run as non-root sudo user'; exit 1; }
. /etc/os-release
[[ "$ID" == ubuntu && "$VERSION_ID" == 24.04 ]] || { echo 'Ubuntu 24.04 required'; exit 1; }
sudo apt-get update
sudo apt-get install -y php8.3-cli php8.3-curl php8.3-xml php8.3-gd php8.3-mbstring php8.3-pgsql php8.3-zip php8.3-intl composer git unzip postgresql-client-16 docker.io docker-compose-v2 python3-venv
sudo systemctl enable --now docker
printf '%s\n' 'Packages installed. Docker access is privileged; use sudo docker, not a public socket.'
