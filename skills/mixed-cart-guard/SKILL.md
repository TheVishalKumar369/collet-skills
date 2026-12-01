---
version: "1.0.0"
name: mixed-cart-guard
description: Simulate mixed-cart minimum-order and lead-time validation rules and scaffold deployable Shopify Cart & Checkout Validation Functions.
---
# Mixed Cart Guard (#32)
1. Run `shopguard mixedcart simulate rules.json --cart cart.json` or MCP `simulate_mixed_cart`.
2. Scaffold Shopify Function extension files with `shopguard mixedcart scaffold rules.json --out ./extensions/mixed-cart`.
