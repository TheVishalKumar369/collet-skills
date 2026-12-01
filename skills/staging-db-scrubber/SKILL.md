---
name: staging-db-scrubber
description: Safely clone production WordPress/MySQL/Postgres SQL dumps to staging without mutating the source file, performing UTF-8 accurate PHP-serialized URL rewriting, deterministic PII anonymization, and live Stripe/Dodo key redaction.
version: "1.0.0"
---

# staging-db-scrubber (#50)

## Safety Rule

- NEVER mutates the input SQL file in-place; always requires a distinct `--out` path.

## Workflow

1. Run `staging-db-scrubber --in ./prod.sql --out ./staging.sql --from https://prod.com --to http://localhost:8080 --keep-admin admin@agency.com` (or MCP tool `scrub_sql_dump`).
2. Verify `serializedStringsRecalculated`, `emailsAnonymized`, `passwordsReset`, and `liveKeysRedacted` in the summary output.
3. Import `./staging.sql` into your staging or local database.
