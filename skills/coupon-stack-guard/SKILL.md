---
version: "1.0.0"
name: coupon-stack-guard
description: Exhaustively simulate Shopify promo codes, automatic discounts, and B2B stacking combinations to catch negative-profit margin leaks.
---
# Coupon Stack Guard (#37)
1. Run `shopguard coupons simulate discounts.json --min-margin 15 --format md` or MCP `simulate_coupon_stacking`.
2. Disable the exact `combinesWith` flags flagged in `rootCauseFlags`.
