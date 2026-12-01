---
name: iap-restore-auditor
description: Catch Apple Guideline 3.1.1 / 3.1.2 IAP & Paywall rejection mistakes and Google Play Billing unacknowledged purchase bugs.
version: "1.0.0"
---

# IAP Restore Auditor (#77)

Use this skill before submitting any app with subscriptions or in-app purchases.

## Workflow
1. Run `iap-restore-auditor ./my-app --format markdown` or invoke `audit_mobile_iap_and_paywalls`.
2. Verify every paywall includes a functional Restore Purchases flow, Terms of Use (EULA) + Privacy Policy links, and clear auto-renewal pricing.
3. Ensure Android Play Billing calls `acknowledgePurchase` / `consumePurchase` and no deprecated `verifyReceipt` calls remain.
