---
name: trade-quote-helper
description: Penny-exact job-site client quote HTML (zero COGS leak) + private margin sheet.
version: "1.0.0"
---

# Trade Quote & Margin Helper (#96)

Integer-cents trade quoting engine for plumbers, electricians, HVAC, and solar installers. Turns materials-catalog.csv + job-spec.json into a clean printable client HTML quote (with markup baked in seamlessly—never leaking COGS) alongside a private owner gross-profit & margin-floor sheet.

## Quick CLI Usage

```bash
npx @bizguard/trade-quote-helper build --catalog materials-catalog.csv --spec job-spec.json
```

## MCP Server

Register `trade-quote-helper-mcp` in `.mcp.json` to expose: `build_trade_quote`.

## Licensing

- Set `COLLET_LICENSE_KEY` or run `bizguard license activate <KEY>` (stored in `~/.collet/licenses.json`).
- Full Pro features & license key -> https://collet-jade.vercel.app/products/trade-quote-helper
