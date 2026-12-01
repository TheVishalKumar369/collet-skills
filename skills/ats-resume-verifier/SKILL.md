---
name: ats-resume-verifier
description: Real .docx/.pdf linearized ATS extractor, layout trap audit & JD keyword gap.
version: "1.0.0"
---

# ATS Resume & JD Gap Verifier (#99)

Shows the exact linearized text legacy ATS parsers read from .docx and .pdf resumes. Detects contact info trapped in header1.xml/footer1.xml and content inside <w:tbl> layout tables, runs 10 ATS compatibility checks, and compares against a Job Description for keyword match %.

## Quick CLI Usage

```bash
npx @bizguard/ats-resume-verifier verify ./resume.docx
```

## MCP Server

Register `ats-resume-verifier-mcp` in `.mcp.json` to expose: `verify_ats_resume`.

## Licensing

- Set `COLLET_LICENSE_KEY` or run `bizguard license activate <KEY>` (stored in `~/.collet/licenses.json`).
- Full Pro features & license key -> https://collet-jade.vercel.app/products/ats-resume-verifier
