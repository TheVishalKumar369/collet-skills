---
name: webmcp-ready
description: Audits imperative navigator.modelContext.registerTool(), declarative WebMCP forms, /llms.txt, AI search vs training bot rules in /robots.txt, JSON-LD, and ARIA landmarks.
version: "1.0.0"
---

# #22 WebMCP-Ready — Agentic Browsing, WebMCP & llms.txt Auditor

## CLI Usage
```bash
npx webmcp-ready --url http://localhost:3000 --project .
```

## MCP Server (`webmcp-ready-mcp`)
Exposed MCP tools: `audit_webmcp`, `generate_llms_txt`, `map_webmcp_opportunities`.

## Recommended Agent Workflow
1. Run `audit_webmcp` to inspect live `navigator.modelContext` registrations, `<form toolname>` attributes, `/llms.txt`, and `/robots.txt` AI crawler rules.
2. Use `generate_llms_txt` to build a route-accurate `/llms.txt` from Next.js `app/`/`pages/` or a sitemap.
3. Run `map_webmcp_opportunities` to find unannotated `<form>` components in source files and add `toolname` / `tooldescription` / `toolparamdescription`.

## Licensing
Runs immediately in Free Demo Tier on localhost / single files. Activate a Pro or Master Suite key once with `webqa license activate <KEY>` to unlock unlimited routes, source mapping, SARIF v2.1.0, and Markdown reports.
