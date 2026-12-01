---
name: wp-speed-fixer
description: Audit WordPress wp_options SQL autoload bloat (>800KB), live plugin CSS/JS asset bloat, render-blocking scripts, missing cache headers, and generate drop-in functions.php/SQL/.htaccess patches.
version: "1.0.0"
---

# wp-speed-fixer (#42)

## Workflow

1. Run `wp-speed-fixer --sql ./dump.sql --url http://localhost:8080 --patches` (or MCP tool `audit_wp_speed`).
2. Review `CRITICAL` `WP_AUTOLOAD_BLOAT_CRITICAL` (>800KB) and top 15 largest autoloaded options.
3. Apply generated SQL cleanup (`UPDATE wp_options SET autoload = 'no' ...`), `functions.php` dequeue snippets, and `.htaccess` compression/expiry rules.
