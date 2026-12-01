---
name: late-invoice-chaser
description: Calculate exact integer-cents AR aging buckets, score client historical payment-lag risk, and generate escalating Stage 1-3 follow-up email drafts locally.
version: "1.0.0"
---

# late-invoice-chaser — FinGuard Workflow

100% local, integer-cents financial analysis. Never uploads financial files externally.

## Workflow Steps
1. Provide the local invoice ledger CSV/JSON (including paid invoices to compute historical days-to-pay).
2. Run `late-invoice-chaser <file>` (or MCP `analyze_late_invoices`) in safe local dry-run mode.
3. Inspect AR aging buckets, chronic late-payer flags, and Stage 1/2/3 drafts. Only add `--send` if explicitly requested with Resend env vars.

## CLI Invocation
```bash
late-invoice-chaser invoices.csv --csv-out aging.csv --pro
# Or via unified CLI:
finguard invoices --help
```

## MCP Tool
- Server binary: `late-invoice-chaser-mcp`
- Tool name: `analyze_late_invoices`

> Operational analysis tool — confirm official filings with a qualified accountant.
