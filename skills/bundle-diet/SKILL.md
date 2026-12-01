---
name: bundle-diet
description: Scans .next/static/chunks, dist/assets, and public/fonts for raw + gzip size budgets, heavy imports (moment, lodash, icon barrels), legacy .ttf fonts, and excessive Google Font weights.
version: "1.0.0"
---

# #29 Bundle-Diet — Next.js/Vite Chunk Size, Heavy Import & Font Weight Analyzer

## CLI Usage
```bash
npx bundle-diet --project . --max-gzip-kb 250
```

## MCP Server (`bundle-diet-mcp`)
Exposed MCP tools: `analyze_bundle`.

## Recommended Agent Workflow
1. Run `analyze_bundle` after building your Next.js or Vite app.
2. Swap heavy non-tree-shakeable libraries (`moment` -> `date-fns`, `lodash` -> `lodash-es`) and code-split large chunks via `next/dynamic` / `React.lazy()`.
3. Convert `.ttf`/`.otf` fonts to subsetted `.woff2` and trim unused Google Font weights.

## Licensing
Runs immediately in Free Demo Tier on localhost / single files. Activate a Pro or Master Suite key once with `webqa license activate <KEY>` to unlock unlimited routes, source mapping, SARIF v2.1.0, and Markdown reports.
