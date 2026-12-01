---
version: "1.0.0"
name: currency-vat-checker
description: Audit Shopify Markets multi-currency rounding, EU/UK VAT-inclusive margin erosion, and >12% cross-market FX arbitrage gaps.
---
# Currency & VAT Margin Checker (#40)
1. Run `shopguard vat audit markets.json --format md --out-csv markets-prices.csv`.
2. Import the corrected Shopify Markets Price List CSV to protect international net margins.
