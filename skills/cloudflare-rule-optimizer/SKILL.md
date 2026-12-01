---
name: cloudflare-rule-optimizer
description: Audit Cloudflare Zone DNS exports or read-only Cloudflare API and live URLs for unproxied origin IP leaks, static asset cache misses (DYNAMIC/BYPASS), multi-hop redirect chains, TLS/HSTS issues, and missing SPF/DMARC records.
version: "1.0.0"
---

# cloudflare-rule-optimizer (#48)

## Safety Guard

- Enforces `localhost` default for live URL checks unless `--allow-remote --i-own-this-target` is explicitly passed.

## Workflow

1. Run `cloudflare-rule-optimizer --zone-json ./zone.json --url http://localhost:8080 --assets /app.js /style.css` (or MCP tool `audit_cloudflare_zone`).
2. Remediate `CRITICAL` `CF_ORIGIN_IP_LEAK` DNS records and weak SSL modes (`flexible` -> `strict`).
3. Apply recommended Cache Rule and Single Redirect Rule JSON in Cloudflare Dashboard.
