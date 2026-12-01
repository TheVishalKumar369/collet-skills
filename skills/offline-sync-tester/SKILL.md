---
name: offline-sync-tester
description: Audit React Native & Flutter offline resilience (timeouts, Idempotency-Key, AsyncStorage safety) and simulate flaky-network mutation queues.
version: "1.0.0"
---

# Offline Sync Tester (#75)

Use this skill to prevent lost writes or duplicate mutations when mobile users switch between subway, 3G, and airplane mode.

## Workflow
1. Run `offline-sync-tester ./my-app --format markdown` or invoke `audit_mobile_offline_sync`.
2. Add `AbortSignal.timeout` / `.timeout()`, `Idempotency-Key` headers, and try/catch around persisted storage JSON parsing.
3. On Pro tier, run flaky-network chaos simulations (`--scenario scenario.json`) to verify FIFO ordering and zero dropped writes.
