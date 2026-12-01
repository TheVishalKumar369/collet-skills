---
version: "1.0.0"
name: bundle-3pl-exploder
description: Explode virtual Shopify bundles into physical 3PL/WMS component SKUs with penny-exact price proration and calculate sellable bundle inventory.
---
# Bundle 3PL Exploder (#33)
1. Run `shopguard bundles explode --bom bom.json --orders orders.json --format csv`.
2. Run `shopguard bundles stock --bom bom.json --inventory stock.csv` to identify bottlenecks and shared-component oversell risks.
