---
name: wp-surface-scanner
description: Run strictly read-only WordPress external surface checks (xmlrpc.php, REST users, debug.log, uploads listing, security headers) and local wp-config.php hygiene audits.
version: "1.0.0"
---

# wp-surface-scanner (#45)

## Safety Guard

- Enforces `localhost` default; pass `--allow-remote --i-own-this-target` only for owned hosts.

## Workflow

1. Run `wp-surface-scanner --url http://localhost:8080 --wp-config ./wp-config.php` (or MCP tool `scan_wp_surface`).
2. Remediate `CRITICAL` exposures (`/wp-content/debug.log`, default placeholder salts) and apply generated `wp-config.php` and `.htaccess` hardening snippets.
