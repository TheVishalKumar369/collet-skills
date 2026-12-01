---
version: "1.0.0"
name: shopping-feed-validator
description: Validate Google Shopping, Meta Commerce, and ChatGPT Commerce feeds for Mod-10 GTIN check digits, title spam, ISO prices, and policy rejections.
---
# Shopping Feed Validator (#38)
1. Run `shopguard feed validate feed.xml --format md --patch-csv cleaned.csv`.
2. Resolve all `CRITICAL` disapprovals before Merchant Center / Meta / ChatGPT upload.
