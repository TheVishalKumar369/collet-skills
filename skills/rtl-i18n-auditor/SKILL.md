---
name: rtl-i18n-auditor
description: Detects UI horizontal overflow, clipped buttons, sibling collisions under +35% text expansion, broken dir=rtl layouts, and missing/mismatched i18n JSON keys.
version: "1.0.0"
---

# #26 RTL-i18n-Auditor — Pseudo-Localization (+35%) & Arabic/Hebrew RTL Overflow Tester

## CLI Usage
```bash
npx rtl-i18n-auditor --url http://localhost:3000 --locales messages/ --project .
```

## MCP Server (`rtl-i18n-auditor-mcp`)
Exposed MCP tools: `audit_rtl_i18n`.

## Recommended Agent Workflow
1. Run `audit_rtl_i18n` with your app URL and `localesDir`.
2. Replace fixed pixel widths and physical `left`/`right` CSS properties with flexible layouts and CSS logical properties (`ms-*`, `pe-*`, `inset-inline-start`).
3. Fix missing translation keys and mismatched `{placeholder}` interpolation variables in locale JSON files.

## Licensing
Runs immediately in Free Demo Tier on localhost / single files. Activate a Pro or Master Suite key once with `webqa license activate <KEY>` to unlock unlimited routes, source mapping, SARIF v2.1.0, and Markdown reports.
