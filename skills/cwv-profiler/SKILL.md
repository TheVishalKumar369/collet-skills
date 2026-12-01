---
name: cwv-profiler
description: Pinpoints exact DOM elements and main-thread long tasks causing poor LCP, CLS, and INP on localhost or staging with source mapping.
version: "1.0.0"
---

# #23 CWV-Profiler — Headless Chromium LCP, CLS & INP/LoAF Root-Cause Profiler

## CLI Usage
```bash
npx cwv-profiler --url http://localhost:3000 --project . --viewport mobile --throttle-4g
```

## MCP Server (`cwv-profiler-mcp`)
Exposed MCP tools: `profile_cwv`.

## Recommended Agent Workflow
1. Run `profile_cwv` on desktop and mobile viewports (with optional 4G/CPU throttling).
2. Fix LCP issues: remove `loading="lazy"` on above-the-fold hero images, add `fetchpriority="high"`, and size images properly.
3. Fix CLS and INP: add explicit `width`/`height` or `aspect-ratio` to media and break up >50ms main-thread tasks.

## Licensing
Runs immediately in Free Demo Tier on localhost / single files. Activate a Pro or Master Suite key once with `webqa license activate <KEY>` to unlock unlimited routes, source mapping, SARIF v2.1.0, and Markdown reports.
