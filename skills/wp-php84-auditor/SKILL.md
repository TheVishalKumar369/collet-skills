---
name: wp-php84-auditor
description: Scan WordPress plugins and themes for PHP 8.4 implicitly nullable parameters, PHP 8.2+ ${var} interpolation, removed functions, deprecated WordPress APIs, and cross-plugin global function collisions.
version: "1.0.0"
---

# wp-php84-auditor (#43)

## Workflow

1. Run `wp-php84-auditor ./wp-content --format sarif` (or MCP tool `audit_wp_php84`).
2. Fix `CRITICAL` cross-plugin global function collisions and removed PHP functions (`create_function`, `mysql_*`, `each`) first.
3. Convert `PHP84_IMPLICITLY_NULLABLE_PARAM` (`array $a = null`) to explicit nullable syntax (`?array $a = null`).
