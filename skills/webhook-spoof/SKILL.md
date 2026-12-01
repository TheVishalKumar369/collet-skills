---
version: "1.0.0"
name: webhook-spoof
description: Test local Stripe, Dodo Payments, Shopify, GitHub, and generic webhook handlers against 5 signature forgery and replay vectors.
---

# Webhook Spoof (#13) — Agent Workflow

## When to Use
- Verifying billing, checkout, or repository webhook handlers reject forged, tampered, expired, or replayed events.

## Workflow
1. **Run 5-Vector Webhook Probe (localhost-locked):**
   ```bash
   secguard webhook --url http://localhost:3000/api/webhooks/stripe --provider stripe --secret whsec_test_123
   ```
   Tests: (1) Missing signature, (2) Invalid signature, (3) Tampered payload, (4) 2-hour-old replay timestamp, (5) Duplicate event ID idempotency.
2. **Remediate:** Ensure raw request body verification, strict timestamp tolerance (<= 300s), and event ID deduplication, then re-run to verify 0 Critical/High findings.
