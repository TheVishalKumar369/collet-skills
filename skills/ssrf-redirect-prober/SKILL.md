---
version: "1.0.0"
name: ssrf-redirect-prober
description: Safely test localhost URL-fetch and callback routes for SSRF using an ephemeral 127.0.0.1 canary listener, cloud metadata IP filter checks, and Open Redirect probes.
---

# SSRF & Redirect Prober (#18) — Agent Workflow

## When to Use
- Auditing webhook previewers, link unfurlers, PDF/image fetchers, or OAuth/login `next`/`callbackUrl` redirects.

## Workflow
1. **Run Canary SSRF + Open Redirect Probe (localhost-locked):**
   ```bash
   secguard ssrf --url http://localhost:3000/api/fetch --mode both --method POST --param url
   ```
2. **Remediate:** Apply the generated `assertSafeOutboundUrl` (DNS resolution + RFC1918/loopback/metadata IP block) and `sanitizeRelativeRedirect` helpers, then re-verify.
