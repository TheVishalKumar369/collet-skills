---
name: contract-renewal-vault
description: Extract vendor auto-renewal notice windows locally & export .ics alarm vaults.
version: "1.0.0"
---

# Contract Renewal Vault (#92)

100% local vendor contract auto-renewal extractor for .docx, .pdf, .md, .txt, .csv, and .json files. Computes exact cancelByDate (renewalDate - noticeDays), flags MISSED_WINDOW/URGENT_UNDER_30D exposure, detects CPI/+% escalators, and exports RFC-5545 .ics 60d/30d/14d calendar alarms.

## Quick CLI Usage

```bash
npx @bizguard/contract-renewal-vault scan ./contracts.csv
```

## MCP Server

Register `contract-renewal-vault-mcp` in `.mcp.json` to expose: `scan_contract_renewals`.

## Licensing

- Set `COLLET_LICENSE_KEY` or run `bizguard license activate <KEY>` (stored in `~/.collet/licenses.json`).
- Full Pro features & license key -> https://collet-jade.vercel.app/products/contract-renewal-vault
