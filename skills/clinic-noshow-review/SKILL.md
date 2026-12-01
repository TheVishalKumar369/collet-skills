---
name: clinic-noshow-review
description: Privacy-safe clinic no-show risk queue & PHI-guarded Google review responder.
version: "1.0.0"
---

# Clinic No-Show & Non-PHI Review Guard (#97)

100% local clinic operations helper that scores unconfirmed/repeat no-show appointment slots, generates strictly non-PHI SMS/email reminders, drafts empathetic Google Business review replies, and runs an automated PHI-Leak Guard blocking diagnosis, treatment, date, or patient-status leaks.

## Quick CLI Usage

```bash
npx @bizguard/clinic-noshow-review noshow ./appointments.csv
```

## MCP Server

Register `clinic-noshow-review-mcp` in `.mcp.json` to expose: `build_noshow_queue`, `draft_google_review_replies`, `validate_phi_guard`.

## Licensing

- Set `COLLET_LICENSE_KEY` or run `bizguard license activate <KEY>` (stored in `~/.collet/licenses.json`).
- Full Pro features & license key -> https://collet-jade.vercel.app/products/clinic-noshow-review
