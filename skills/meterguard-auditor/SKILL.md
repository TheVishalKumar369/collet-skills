---
name: meterguard-auditor
description: Audit metered AI/SaaS usage-event JSONL/CSV logs for duplicate idempotency keys, probable retry duplicates, missing keys, invalid quantities, out-of-period timestamps, and runaway usage spikes.
version: "1.0.0"
---

# meterguard-auditor — FinGuard Workflow

100% local, integer-cents financial analysis. Never uploads financial files externally.

## Workflow Steps
1. Locate the local JSONL or CSV usage-event log file.
2. Run `meterguard-auditor <file>` (or MCP tool `audit_usage_events`) to detect missing idempotency keys, duplicate retries, and >5x hourly spikes.
3. Review exact integer-cents overbill exposure and inspect the cleaned deduplicated JSONL before forwarding to Stripe/Dodo.

## CLI Invocation
```bash
meterguard-auditor usage.jsonl --window 5 --clean-out clean.jsonl --fail-on-critical --pro
# Or via unified CLI:
finguard meter --help
```

## MCP Tool
- Server binary: `meterguard-auditor-mcp`
- Tool name: `audit_usage_events`

> Operational analysis tool — confirm official filings with a qualified accountant.
