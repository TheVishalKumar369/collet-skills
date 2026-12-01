---
name: flake-killer
description: Diagnoses flaky Playwright E2E failures from trace .zip archives and scans spec files for waitForTimeout, brittle CSS chains, CSS-module hashes, un-awaited assertions, and force:true.
version: "1.0.0"
---

# #24 Flake-Killer — Playwright Trace (.zip) & Brittle Selector Analyzer

## CLI Usage
```bash
npx flake-killer --trace test-results/trace.zip --specs tests/e2e
```

## MCP Server (`flake-killer-mcp`)
Exposed MCP tools: `analyze_flakes`.

## Recommended Agent Workflow
1. Run `analyze_flakes` with `traceZipPath` and/or `specPath` to extract failed/slow actions, 4xx/5xx API errors, console errors, and brittle locator anti-patterns.
2. Apply the deterministic rewrite recommendations (`getByRole`, `getByLabel`, `getByTestId`, `await expect(locator).toBeVisible()`).
3. Re-run the Playwright test suite to verify flake elimination.

## Licensing
Runs immediately in Free Demo Tier on localhost / single files. Activate a Pro or Master Suite key once with `webqa license activate <KEY>` to unlock unlimited routes, source mapping, SARIF v2.1.0, and Markdown reports.
