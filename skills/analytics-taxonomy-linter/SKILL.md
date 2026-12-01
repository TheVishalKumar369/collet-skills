---
name: analytics-taxonomy-linter
description: TypeScript AST linter for PostHog, Mixpanel, Segment, Amplitude, and GA4 event naming drift, near-duplicate events, PII leaks, and typed SDK generation.
version: "1.0.0"
---

# Analytics Taxonomy Linter (#88)

## CLI Workflow
`analytics-taxonomy-linter lint --repo ./src --convention snake_case --sdk-out src/lib/typed-analytics.ts --docs-out EVENTS.md --ci`

## MCP Tools
- `lint_analytics_taxonomy`: Extracts analytics calls via the TypeScript Compiler API, flags naming drift, near-duplicate events, dynamic event strings, and PII leaks, and generates `typed-analytics.ts` + `EVENTS.md`.
