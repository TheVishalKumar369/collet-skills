---
version: "1.0.0"
name: bundle-secret-watcher
description: Scan compiled client JS bundles (.next/static, dist/, build/), sourcemaps, .env files, and NEXT_PUBLIC_/VITE_ variables for leaked API keys, private keys, and high-entropy secrets.
---

# Bundle Secret Watcher (#16) — Agent Workflow

## When to Use
- Before deploying a Next.js, Vite, or React production build.
- As a pre-commit (`--staged`) or CI gate to prevent leaking server-only credentials into browser bundles.

## Workflow
1. **Scan Compiled Bundles & Env Files:**
   ```bash
   secguard secrets . --format sarif
   ```
2. **Remediate:** Move leaked keys out of `NEXT_PUBLIC_*`/`VITE_*` into server-only routes, rotate any exposed credentials, rebuild, and re-scan.
