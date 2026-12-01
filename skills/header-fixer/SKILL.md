---
version: "1.0.0"
name: header-fixer
description: Audit live HTTP security headers (CSP, HSTS, X-Frame-Options, Referrer-Policy, Permissions-Policy, X-Powered-By) and CORS origin reflection, and generate Next.js, Express, or Hono middleware patches.
---

# Header Fixer (#15) — Agent Workflow

## When to Use
- Auditing production or localhost apps for missing browser security headers, weak CSP (`unsafe-eval`, wildcard `*`), or reflected `Access-Control-Allow-Origin` with credentials.

## Workflow
1. **Audit Live Endpoint & CORS:**
   ```bash
   secguard headers --url http://localhost:3000 --framework nextjs --format markdown
   ```
2. **Apply Generated Patch:** Copy the tailored `next.config.mjs`, Express, or Hono header middleware from the output and re-run to confirm Grade A.
