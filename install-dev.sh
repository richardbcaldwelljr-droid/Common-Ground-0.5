#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ $(id -u) != 0 ]] || { echo 'Run as non-root'; exit 1; }
[[ ${CG_CONFIRM_FRESH:-} == YES ]] || { echo 'Set CG_CONFIRM_FRESH=YES for a new isolated database only'; exit 1; }
[[ ! -e web/sites/default/settings.php ]] || { echo 'Existing settings; refusing reinstall'; exit 1; }
[[ -n ${CG_DB_PASSWORD:-} && ${CG_DB_PASSWORD} =~ ^[a-fA-F0-9]{32,}$ ]] || { echo 'Set CG_DB_PASSWORD to at least 32 hex characters'; exit 1; }
[[ -n ${CG_ADMIN_PASSWORD:-} && ${#CG_ADMIN_PASSWORD} -ge 20 ]] || { echo 'Set a temporary admin password (20+ characters)'; exit 1; }
export CG_DB_PASSWORD
# Preserve only the required variable across sudo.
sudo --preserve-env=CG_DB_PASSWORD docker compose up -d --wait
export PGPASSWORD="$CG_DB_PASSWORD"
psql -h 127.0.0.1 -p 55432 -U cg_dev -d common_ground -v ON_ERROR_STOP=1 -Atc "SELECT count(*) FROM information_schema.tables WHERE table_schema='public' AND table_name='users_field_data'" | grep -qx 0
composer install --no-interaction --prefer-dist
composer check-platform-reqs
vendor/bin/drush site:install minimal --db-url="pgsql://cg_dev:${CG_DB_PASSWORD}@127.0.0.1:55432/common_ground" --account-name=cg_admin --account-pass="$CG_ADMIN_PASSWORD" --site-name='Common Ground DEV' -y
vendor/bin/drush en cg_platform cg_identity cg_rights cg_knowledge cg_spatial cg_evidence cg_cultivation cg_automation cg_devices cg_exchange cg_production cg_community cg_publishing cg_education cg_portability cg_operations -y
