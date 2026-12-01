---
name: aeo-citation-tracker
description: Audits whether ChatGPT Search, Claude, Perplexity, and Google AI Overviews can read and cite a URL via raw HTTP vs Playwright SSR/CSR diff, JSON-LD entity validation, and answer structure.
version: "1.0.0"
---

# #30 AEO-Citation-Tracker — SSR vs CSR AI Visibility, JSON-LD & Answer-Readiness Auditor

## CLI Usage
```bash
npx aeo-citation-tracker --url http://localhost:3000 --format markdown
```

## MCP Server (`aeo-citation-tracker-mcp`)
Exposed MCP tools: `audit_aeo_citation`.

## Recommended Agent Workflow
1. Run `audit_aeo_citation` on key landing, docs, and product URLs.
2. Eliminate `csr-only-blind-spot` by server-rendering primary copy so raw HTTP HTML retains >= 30% (ideally 90%+) of visible text.
3. Add complete JSON-LD entities (`Organization`, `FAQPage`, `Product`, `Article`), question headings with 40–70 word answer blocks, author/date signals, and `/llms.txt`.

## Licensing
Runs immediately in Free Demo Tier on localhost / single files. Activate a Pro or Master Suite key once with `webqa license activate <KEY>` to unlock unlimited routes, source mapping, SARIF v2.1.0, and Markdown reports.
