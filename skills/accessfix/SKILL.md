---
name: accessfix
description: Live-DOM WCAG 2.2 AA accessibility auditor, Tab-stepping keyboard trap & focus-visible checker, and local source mapper. Trigger for WCAG/ADA/EAA compliance audits or a11y fixes.
version: "1.0.0"
---

# #21 AccessFix — Live-DOM WCAG 2.2 AA & Keyboard Flow Auditor

## CLI Usage
```bash
npx accessfix --url http://localhost:3000 --project . --format markdown
```

## MCP Server (`accessfix-mcp`)
Exposed MCP tools: `audit_url`, `verify_fix`, `export_report`.

## Recommended Agent Workflow
1. Run `audit_url` against the target URL with `projectDir` to capture WCAG 2.2 AA violations (deduplicated across nav/header/footer) and keyboard flow issues.
2. Patch the exact `{ file, line }` returned by the local source mapper (missing `alt`, contrast, `focus-visible`, native `<button>` vs `<div onClick>`, skip links).
3. Re-run `verify_fix` with `previousRules` to confirm 0 regressions before shipping.

## Licensing
Runs immediately in Free Demo Tier on localhost / single files. Activate a Pro or Master Suite key once with `webqa license activate <KEY>` to unlock unlimited routes, source mapping, SARIF v2.1.0, and Markdown reports.
