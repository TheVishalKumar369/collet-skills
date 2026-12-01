---
name: newsletter-link-guard
description: Pre-send QA gate for Ghost, Substack, Beehiiv, and raw HTML/Markdown newsletters checking draft/localhost URLs, live 404s/redirect loops, UTM consistency, image alt text, Gmail 102KB clipping, and spam phrases.
version: "1.0.0"
---

# newsletter-link-guard (#47)

## Workflow

1. Run `newsletter-link-guard ./issue.html --require-utm --utm-source newsletter` (or MCP tool `audit_newsletter`).
2. Fix any `CRITICAL` accidental draft/localhost links, dead 404s, or redirect loops.
3. Reduce HTML size below 102 KB if `NL_GMAIL_102KB_CLIP` triggers.
