---
name: freelancer-tax-runway
description: Compute irregular-income tax reserve vault targets, multi-scenario cash runway (Base, -35% Conservative, Zero-Rev), and -10% FX shock stress tests locally.
version: "1.0.0"
---

# freelancer-tax-runway — FinGuard Workflow

100% local, integer-cents financial analysis. Never uploads financial files externally.

## Workflow Steps
1. Provide multi-currency cash balances, monthly fixed burn in home currency, historical payouts CSV, and tax rate profile.
2. Run `freelancer-tax-runway ...` (or MCP `calculate_tax_runway`).
3. Ring-fence the Tax Reserve Vault Target immediately and evaluate emergency & FX-shocked runway months.

## CLI Invocation
```bash
freelancer-tax-runway --reserves "USD:10000,NPR:250000" --home-currency NPR --fx "USD:135" --burn 200000 --income-csv payouts.csv --tax-rate 5 --pro
# Or via unified CLI:
finguard runway --help
```

## MCP Tool
- Server binary: `freelancer-tax-runway-mcp`
- Tool name: `calculate_tax_runway`

> Operational analysis tool — confirm official filings with a qualified accountant.
