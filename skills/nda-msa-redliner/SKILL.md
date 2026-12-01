---
name: nda-msa-redliner
description: 100% local NDA/MSA red-flag scanner with 12 traps & counter-clause redlines.
version: "1.0.0"
---

# NDA & MSA Redliner (#93)

Privacy-first local contract scanner reading .docx, .pdf, .md, and .txt agreements against 12 commercial traps (uncapped liability, background IP assignment, broad indemnification, Net 90 terms, unilateral termination). Outputs 0–100 Risk Score, exact quotes, and balanced counter-language.

## Quick CLI Usage

```bash
npx @bizguard/nda-msa-redliner scan ./client-msa.docx
```

## MCP Server

Register `nda-msa-redliner-mcp` in `.mcp.json` to expose: `scan_contract_file`, `scan_contract_text`.

## Licensing

- Set `COLLET_LICENSE_KEY` or run `bizguard license activate <KEY>` (stored in `~/.collet/licenses.json`).
- Full Pro features & license key -> https://collet-jade.vercel.app/products/nda-msa-redliner
