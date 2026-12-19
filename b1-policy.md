# B1 adoption policy
Drupal 11 is the provisional baseline, not a verified version lock. Use Composer with a committed lockfile and supported PHP/PostgreSQL versions. No contributed package becomes mandatory before a clean install, update, security and domain acceptance review. Recipes configure essential, comprehensive, demo and development variants; demo/dev fixtures and credentials must never enter production. Custom installations require dependency closure. Configuration synchronization excludes secrets, user records and mutable operational state. Native entities own their identities; specialized ledgers supplement rather than mirror them. Use entity access plus field access and query filtering; verify Views, JSON:API, search, exports and background workers. Disable unreviewed routes. Use private file delivery and rights checks. Config schema and install/update/uninstall tests are required. Group is not a tenant security boundary by itself. Commerce is not a substitute for conservation or financial allocation invariants. Optional modules must fail explicitly when unavailable.

## Verification sequence
1. Provision supported PHP with required extensions, Composer, PostgreSQL and PostGIS.
2. Resolve core and each candidate in isolated builds; record exact versions, advisory status, licenses and transitive dependencies.
3. Run clean install, config import/export, update and uninstall tests; test essential and comprehensive recipes.
4. Run resource-specific acceptance cases in b1-native-fit.csv and dependency gates in b1-dependencies.csv.
5. Reject or replace candidates that fail; record decision and migration path.
6. Freeze lockfile only after approval.

No live package metadata or dependency resolution was performed. Local PHP CLI lacks PDO PostgreSQL, DOM, mbstring and GD; Composer is absent. B2 may draft custom entities but schema freeze remains blocked.
