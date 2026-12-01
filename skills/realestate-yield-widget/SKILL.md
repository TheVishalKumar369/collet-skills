---
name: realestate-yield-widget
description: White-label Mortgage, Cap Rate, Cashflow & DSCR Shadow-DOM widget + WP .zip.
version: "1.0.0"
---

# YieldPulse Real Estate & DSCR Widget (#100)

Embeddable Shadow-DOM Web Component (<yieldpulse-widget>) and CLI/MCP deal analyzer for mortgage brokers, real-estate blogs, and STR agencies. Computes penny-exact P&I amortization, NOI, Cap Rate, Cash-on-Cash, 1% Rule, and color-coded DSCR with CTA/Lead Webhook and WordPress .zip.

## Quick CLI Usage

```bash
npx @bizguard/realestate-yield-widget analyze --price 375000 --down-pct 20 --rate 6.5 --rent 3600
```

## MCP Server

Register `realestate-yield-widget-mcp` in `.mcp.json` to expose: `analyze_rental_deal`, `compile_yieldpulse_widget`.

## Licensing

- Set `COLLET_LICENSE_KEY` or run `bizguard license activate <KEY>` (stored in `~/.collet/licenses.json`).
- Full Pro features & license key -> https://collet-jade.vercel.app/products/realestate-yield-widget
