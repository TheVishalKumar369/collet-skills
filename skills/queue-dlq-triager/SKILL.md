---
name: queue-dlq-triager
description: Cluster BullMQ, AWS SQS, or Sidekiq DLQ JSON/JSONL failure exports into distinct root-cause clusters, classify TRANSIENT_SAFE_REPLAY vs POISON_PILL_CODE_BUG, and generate a rate-limited idempotent replay script.
version: "1.0.0"
---

# Queue DLQ Triager Workflow

1. Export failed jobs from BullMQ, SQS, or Sidekiq as JSON or JSONL.
2. Run `queue-dlq-triager dlq.jsonl --replay-script` or invoke `triage_dlq` MCP tool.
3. Replay ONLY `TRANSIENT_SAFE_REPLAY` job IDs with rate limiting; fix code bugs for `POISON_PILL_CODE_BUG` clusters first.
