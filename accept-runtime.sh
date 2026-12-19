#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
export PGPASSWORD="${CG_DB_PASSWORD:?Set database password}"
composer validate --no-check-publish
composer check-platform-reqs
test -s composer.lock
psql -h 127.0.0.1 -p 55432 -U cg_dev -d common_ground -v ON_ERROR_STOP=1 -c "SELECT version(), PostGIS_Full_Version(); SELECT ST_IsValid(ST_GeomFromText('POINT(0 0)',4326));"
vendor/bin/drush status --fields=bootstrap,db-status,drupal-version
vendor/bin/drush php:eval 'if (!\Drupal::database()->query("SELECT 1")->fetchField()) { throw new \RuntimeException("Database failed"); } foreach (glob(DRUPAL_ROOT . "/modules/custom/cg_*") as $dir) { if (!\Drupal::moduleHandler()->moduleExists(basename($dir))) { throw new \RuntimeException("Module missing: " . $dir); } }'
echo 'Runtime smoke checks passed; not feature acceptance.'
