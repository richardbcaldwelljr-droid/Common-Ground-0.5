# Common Ground v0.5 — Milestone 0.1

Development-only package. No production deployment. Use a fresh Ubuntu 24.04 VPS with a non-root sudo account and SSH keys. Restrict inbound access to SSH from trusted addresses; do not expose database or PHP development server. No domain required.

1. Extract package and enter directory. Run `bash scripts/provision-ubuntu.sh` (installs system packages; review first).
2. Set `CG_DB_PASSWORD` to a random hex secret (e.g. `openssl rand -hex 32`), `CG_ADMIN_PASSWORD` to a separate strong temporary secret, and `CG_CONFIRM_FRESH=YES` in the shell. Never commit secrets. Run `bash scripts/install-dev.sh`. Installation passes temporary credentials as local process arguments; use an isolated trusted server, rotate admin password after install. Database container uses a development-only privileged database account.
3. Run `bash scripts/accept-runtime.sh`. Save sanitized results. Review and commit the generated composer.lock after dependency audit. No lockfile is supplied yet.
4. For private browser smoke testing, run `php -S 127.0.0.1:8080 -t web web/.ht.router.php` if scaffold router exists, and forward port via `ssh -L 8080:127.0.0.1:8080 user@server`. This is not production hosting.
5. Create a private GitHub repository, initialize Git locally, review ignored files and commit source and lockfile (not secrets, vendor, database or settings). Push using your own authenticated Git client. The supplied workflow tests fresh disposable Drupal and PostGIS environments. It does not deploy. Review third-party action versions and pin commit SHAs before relying on CI. CI has not been executed.

ADR-23–25 are approved in specifications/approved-decisions.json; earlier reports are historical snapshots. No geographic discovery activation. Runtime smoke checks do not establish application feature acceptance. Do not apply prototype SQL as migrations. Existing installation is not overwritten intentionally; use fresh disposable infrastructure only. Separate staging and production provisioning, hardened web server, TLS, backup restore and least-privilege DB roles remain future work.
