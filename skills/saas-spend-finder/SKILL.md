---
name: saas-spend-finder
description: Scan local bank/card CSV statements to uncover recurring SaaS subscriptions, stealth vendor price hikes (>8%), overlapping tool categories, and upcoming renewals.
version: "1.0.0"
---

# saas-spend-finder — FinGuard Workflow

100% local, integer-cents financial analysis. Never uploads financial files externally.

## Workflow Steps
1. Export one or more bank/credit-card CSV statements locally.
2. Run `saas-spend-finder <csv...> --csv-out savings.csv` (or MCP `find_saas_spend`).
3. Review stealth price hikes, overlapping categories (e.g. Jira + Linear), and upcoming 30-day renewals.

## CLI Invocation
```bash
saas-spend-finder statement.csv --csv-out saas-savings.csv --pro
# Or via unified CLI:
finguard spend --help
```

## MCP Tool
- Server binary: `saas-spend-finder-mcp`
- Tool name: `find_saas_spend`

> Operational analysis tool — confirm official filings with a qualified accountant.
