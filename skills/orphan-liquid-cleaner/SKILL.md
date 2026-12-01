---
version: "1.0.0"
name: orphan-liquid-cleaner
description: Scan Shopify themes for 40+ uninstalled app script signatures, render-blocking tags, duplicate pixels, orphan snippets, and stale settings_data.json blocks.
---
# Orphan Liquid Cleaner (#36)
1. Run `shopguard liquid scan ./theme-dir --format md` or MCP `scan_shopify_theme_bloat`.
2. Apply unified diffs on a duplicated staging theme following the rollback checklist.
