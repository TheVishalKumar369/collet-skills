---
name: construction-rfp-scorer
description: Triage tender bonding, liquidated damages & pay-if-paid into Bid/No-Bid scores.
version: "1.0.0"
---

# Construction RFP Bid/No-Bid Scorer (#95)

Local subcontractor RFP/tender scorer for .docx, .pdf, .md, and .txt bid packages. Extracts site-walk/RFI/bid deadlines, daily liquidated damages, bid/performance/payment bonds, retainage %, CGL limits, Davis-Bacon prevailing wage, and pay-if-paid clauses against your contractor profile.

## Quick CLI Usage

```bash
npx @bizguard/construction-rfp-scorer score ./tender.pdf
```

## MCP Server

Register `construction-rfp-scorer-mcp` in `.mcp.json` to expose: `score_rfp_file`, `score_rfp_text`.

## Licensing

- Set `COLLET_LICENSE_KEY` or run `bizguard license activate <KEY>` (stored in `~/.collet/licenses.json`).
- Full Pro features & license key -> https://collet-jade.vercel.app/products/construction-rfp-scorer
