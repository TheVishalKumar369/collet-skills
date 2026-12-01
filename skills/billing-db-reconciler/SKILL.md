---
name: billing-db-reconciler
description: Reconcile Stripe/Dodo billing exports against App DB users to catch Zombie-Pro MRR leaks, Paid-but-Locked customers, plan tier mismatches, and orphan subscription IDs.
version: "1.0.0"
---

# billing-db-reconciler — FinGuard Workflow

100% local, integer-cents financial analysis. Never uploads financial files externally.

## Workflow Steps
1. Export active/cancelled subscriptions from Stripe or Dodo and user access records from your App DB.
2. Run `billing-db-reconciler --billing <file> --app-db <file> --sql-out sync-fix.sql` (or MCP `reconcile_billing_db`).
3. Prioritize CRITICAL `PAID_BUT_LOCKED` customers immediately, then review the commented dry-run SQL transaction before applying.

## CLI Invocation
```bash
billing-db-reconciler --billing stripe.csv --app-db users.csv --sql-out sync-fix.sql --pro
# Or via unified CLI:
finguard reconcile --help
```

## MCP Tool
- Server binary: `billing-db-reconciler-mcp`
- Tool name: `reconcile_billing_db`

> Operational analysis tool — confirm official filings with a qualified accountant.
