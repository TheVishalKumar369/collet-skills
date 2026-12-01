---
version: "1.0.0"
name: shopfunc-migrator
description: Migrate legacy Ruby Shopify Scripts (Line Item, Shipping, Payment) into TypeScript Shopify Functions with contract and 256 KB budget validation.
---
# Shopify Scripts to Functions Migrator (#35)
1. Analyze `.rb` script: `shopguard migrate analyze legacy.rb`.
2. Generate Shopify Function + edge-case tests: `shopguard migrate migrate legacy.rb --out ./extensions/migrated`.
3. Validate contract & 256 KB budget: `shopguard migrate validate-contract out.json --type LINE_ITEM`.
