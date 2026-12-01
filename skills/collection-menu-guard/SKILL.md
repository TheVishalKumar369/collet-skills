---
version: "1.0.0"
name: collection-menu-guard
description: Snapshot Shopify collections, menus, and URL redirects, diff against baseline, and generate reviewable GraphQL restore mutation plans.
---
# Collection & Menu Guard (#34)
1. Capture read-only baseline: `shopguard collections snapshot --shop <domain>`.
2. Diff snapshots: `shopguard collections diff baseline.json current.json`.
3. Generate dry-run restore plan: `shopguard collections restore baseline.json current.json` (pass `--apply` only with explicit approval).
