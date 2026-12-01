---
version: "1.0.0"
name: ratelimit-prober
description: Verify auth, AI-generation, and checkout endpoints enforce HTTP 429 rate limits, Retry-After/X-RateLimit headers, and HTTP 413 oversized payload caps.
---

# RateLimit Prober (#14) — Agent Workflow

## When to Use
- Hardening `/api/auth/login`, `/api/ai/*`, and checkout routes against brute-force, credential stuffing, and LLM cost exhaustion.

## Workflow
1. **Run Controlled Burst & Payload-Cap Probe (localhost-locked):**
   ```bash
   secguard ratelimit --url http://localhost:3000/api/auth/login --count 30 --concurrency 10 --oversized-mb 2
   ```
2. **Inspect Metrics:** Verify HTTP 429 triggers within the burst, `Retry-After` / `X-RateLimit-*` headers are present, and oversized payloads return `413 Payload Too Large`.
3. **Remediate:** Apply the generated Upstash/Express/Next.js rate-limit & body-size middleware patch and re-test.
