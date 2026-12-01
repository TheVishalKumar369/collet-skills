---
name: intercompany-elim-checker
description: Match multi-entity intercompany AR/AP and Revenue/Expense ledgers, flag one-sided/cutoff/FX discrepancies, and build penny-balanced Elimination Journal CSVs.
version: "1.0.0"
---

# intercompany-elim-checker — FinGuard Workflow

100% local, integer-cents financial analysis. Never uploads financial files externally.

## Workflow Steps
1. Gather intercompany CSV exports from 2 or more group entities.
2. Run `intercompany-elim-checker <csv1> <csv2> --journal-out elim.csv` (or MCP `reconcile_intercompany`).
3. Resolve unmatched one-sided entries and cutoff mismatches, then confirm Debit === Credit balance in the exported journal CSV.

## CLI Invocation
```bash
intercompany-elim-checker parent-ic.csv sub-ic.csv --fx-tolerance-cents 500 --journal-out elim.csv --pro
# Or via unified CLI:
finguard elim --help
```

## MCP Tool
- Server binary: `intercompany-elim-checker-mcp`
- Tool name: `reconcile_intercompany`

> Operational analysis tool — confirm official filings with a qualified accountant.
