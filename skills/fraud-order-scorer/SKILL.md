---
version: "1.0.0"
name: fraud-order-scorer
description: Score Medium/High-risk Shopify orders across 12 fraud signals and draft Customer ID / Micro-Auth verification emails.
---
# Fraud Order Scorer (#31)
1. Run `shopguard fraud score <orders.json|csv> --aov <storeAov> --format md` or MCP `score_shopify_orders`.
2. Send generated Micro-Auth / Photo ID email for `VERIFY_CUSTOMER`; hold fulfillment for `HOLD_AND_CANCEL`.
