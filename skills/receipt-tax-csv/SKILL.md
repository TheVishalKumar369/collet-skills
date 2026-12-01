---
name: receipt-tax-csv
description: Batch-extract local software receipts and invoices (TXT, HTML, EML, JSON, PDF) into an accountant-ready multi-currency Tax CSV with duplicate receipt detection.
version: "1.0.0"
---

# receipt-tax-csv — FinGuard Workflow

100% local, integer-cents financial analysis. Never uploads financial files externally.

## Workflow Steps
1. Point the tool at a local folder of receipts/invoices (100% local — no cloud upload).
2. Run `receipt-tax-csv <folder> --base-currency USD --csv-out tax.csv` (or MCP `extract_receipts_tax_csv`).
3. Review flagged duplicate receipts, category totals, and pass the Tax CSV to your accountant.

## CLI Invocation
```bash
receipt-tax-csv ./receipts --base-currency USD --csv-out tax-expenses.csv --pro
# Or via unified CLI:
finguard receipts --help
```

## MCP Tool
- Server binary: `receipt-tax-csv-mcp`
- Tool name: `extract_receipts_tax_csv`

> Operational analysis tool — confirm official filings with a qualified accountant.
