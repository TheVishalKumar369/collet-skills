---
name: client-doc-chase
description: Track missing monthly accounting client documents, compute firm-wide completion %, draft polite missing-only Email/WhatsApp reminders, and render a standalone HTML status dashboard.
version: "1.0.0"
---

# client-doc-chase — FinGuard Workflow

100% local, integer-cents financial analysis. Never uploads financial files externally.

## Workflow Steps
1. Load the firm monthly `clients-checklist.json` or CSV tracker.
2. Run `client-doc-chase <file> --html-out dashboard.html` (or MCP `chase_client_documents`).
3. Review generated Email and WhatsApp drafts (listing only missing items per client) and share the HTML status dashboard internally.

## CLI Invocation
```bash
client-doc-chase clients-checklist.json --firm-name "Your CPA Firm" --html-out dashboard.html --pro
# Or via unified CLI:
finguard docchase --help
```

## MCP Tool
- Server binary: `client-doc-chase-mcp`
- Tool name: `chase_client_documents`

> Operational analysis tool — confirm official filings with a qualified accountant.
