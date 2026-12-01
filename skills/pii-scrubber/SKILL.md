---
name: pii-scrubber
description: Deterministically scrub PII and credentials from production logs, CSVs, JSONL, and SQL dumps locally with Luhn credit-card validation and correlated pseudonyms.
version: "1.0.0"
---

# PII Scrubber (#87)

## CLI Workflow
`pii-scrubber scrub --input prod.log --out prod.clean.log --mode pseudonym`

## MCP Tools
- `scrub_pii_file`: Redacts emails, phones, IPv4/IPv6, SSNs, Luhn-validated credit cards (ignoring non-Luhn 16-digit IDs), JWTs, Bearer tokens, API keys, and DB URLs while printing only category counts.
