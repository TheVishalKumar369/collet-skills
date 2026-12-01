---
name: agency-handoff-auditor
description: Run a 30-point pre-launch and client handoff audit catching Disallow:/, noindex tags, missing sitemap.xml/llms.txt, broken homepage links, Lorem ipsum copy, security headers, and DNS MX/SPF/DMARC, exporting branded Markdown/HTML handoff packs.
version: "1.0.0"
---

# agency-handoff-auditor (#49)

## Safety Guard

- Enforces `localhost` default; pass `--allow-remote --i-own-this-target` only for client domains you are authorized to audit.

## Workflow

1. Run `agency-handoff-auditor --url http://localhost:8080 --agency "Your Agency" --format html --output ./handoff.html` (or MCP tool `audit_agency_handoff`).
2. Resolve every `CRITICAL` indexing blocker (`Disallow: /`, `noindex`) and `HIGH` placeholder copy / broken link issue before launch.
3. Deliver the exported Markdown or printable HTML Handoff Pack to the client.
