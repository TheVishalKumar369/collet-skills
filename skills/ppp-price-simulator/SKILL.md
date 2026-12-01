---
name: ppp-price-simulator
description: Model COGS-protected regional Purchasing Power Parity (PPP) pricing tiers across 55+ countries for Dodo Payments & Stripe without ever breaching target gross margin.
version: "1.0.0"
---

# ppp-price-simulator — FinGuard Workflow

100% local, integer-cents financial analysis. Never uploads financial files externally.

## Workflow Steps
1. Gather base USD price, variable USD COGS (e.g. AI tokens), payment gateway fees, and minimum target gross margin %.
2. Run `ppp-price-simulator --price <usd> --cogs <usd> --min-margin <pct>` (or MCP `simulate_ppp_pricing`).
3. Export the COGS-protected charm-rounded regional pricing CSV for Dodo Payments / Stripe.

## CLI Invocation
```bash
ppp-price-simulator --price 29 --cogs 6.50 --min-margin 50 --csv-out ppp-tiers.csv --pro
# Or via unified CLI:
finguard ppp --help
```

## MCP Tool
- Server binary: `ppp-price-simulator-mcp`
- Tool name: `simulate_ppp_pricing`

> Operational analysis tool — confirm official filings with a qualified accountant.
