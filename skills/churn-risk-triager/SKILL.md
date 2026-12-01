---
name: churn-risk-triager
description: Merge billing dunning, product usage drop-offs, and support ticket sentiment into a deterministic 0-100 MRR-ranked weekly churn save-list.
version: "1.0.0"
---

# churn-risk-triager — FinGuard Workflow

100% local, integer-cents financial analysis. Never uploads financial files externally.

## Workflow Steps
1. Export billing status, product login/seat usage, and support tickets CSV/JSON.
2. Run `churn-risk-triager --billing <file> --usage <file> --support <file>` (or MCP `triage_churn_risk`).
3. Work top-down by weighted MRR at risk across `IMMEDIATE_OUTREACH`, `DUNNING_RECOVERY`, and `WATCHLIST`.

## CLI Invocation
```bash
churn-risk-triager --billing billing.csv --usage usage.csv --support support.csv --csv-out save-list.csv --pro
# Or via unified CLI:
finguard churn --help
```

## MCP Tool
- Server binary: `churn-risk-triager-mcp`
- Tool name: `triage_churn_risk`

> Operational analysis tool — confirm official filings with a qualified accountant.
