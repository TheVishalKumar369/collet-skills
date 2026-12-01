---
name: wp-i18n-guard
description: Audit WordPress .po/.pot files for fatal PHP 8+ printf placeholder mismatches (%1$s vs %1$d), untranslated/fuzzy coverage, brand glossary violations, and PHP text-domain mismatches.
version: "1.0.0"
---

# wp-i18n-guard (#44)

## Workflow

1. Run `wp-i18n-guard ./languages --php-dir ./theme --text-domain my-theme --glossary ./glossary.json --ci` (or MCP tool `audit_wp_i18n`).
2. Fix every `CRITICAL` `WP_I18N_PRINTF_MISMATCH` before deploying translations to PHP 8+ WordPress sites.
3. Resolve `WP_I18N_GLOSSARY_VIOLATION` and `WP_I18N_TEXT_DOMAIN_MISMATCH` findings.
