---
name: email-html-checker
description: Pre-flight auditor for HTML, MJML, and React Email templates checking Gmail 102KB clipping, unsupported CSS (grid/flex/svg/var), mobile 375px overflow, and dark-mode contrast.
version: "1.0.0"
---

# #27 Email-HTML-Checker — Gmail 102KB, Outlook/Gmail CSS & Dark-Mode Auditor

## CLI Usage
```bash
npx email-html-checker --file dist/emails/welcome.html --format markdown
```

## MCP Server (`email-html-checker-mcp`)
Exposed MCP tools: `audit_email_html`.

## Recommended Agent Workflow
1. Run `audit_email_html` on rendered HTML email templates.
2. Keep HTML under 102,000 bytes, replace `display: grid/flex` and `<svg>` with table layouts and hosted PNGs, and use absolute `https://` URLs.
3. Resolve mobile 375px horizontal overflow and dark-mode contrast findings.

## Licensing
Runs immediately in Free Demo Tier on localhost / single files. Activate a Pro or Master Suite key once with `webqa license activate <KEY>` to unlock unlimited routes, source mapping, SARIF v2.1.0, and Markdown reports.
