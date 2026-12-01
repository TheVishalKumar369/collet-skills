---
name: link-og-crawler
description: Bounded same-origin BFS technical SEO crawler detecting 4xx/5xx links, multi-hop redirect chains, duplicate titles/descriptions, canonical mismatches, and broken og:image URLs.
version: "1.0.0"
---

# #25 Link-OG-Crawler — Pre-Launch 404, Redirect-Chain & OG-Card SEO Crawler

## CLI Usage
```bash
npx link-og-crawler --url http://localhost:3000 --max-pages 50 --external
```

## MCP Server (`link-og-crawler-mcp`)
Exposed MCP tools: `crawl_site`.

## Recommended Agent Workflow
1. Run `crawl_site` against staging or localhost before launch.
2. Resolve all HTTP 4xx/5xx internal links, collapse multi-hop 301/302 redirect chains, and deduplicate `<title>` / `<meta name="description">`.
3. Verify every `og:image` returns HTTP 200 with a valid image MIME type (1200x630 recommended).

## Licensing
Runs immediately in Free Demo Tier on localhost / single files. Activate a Pro or Master Suite key once with `webqa license activate <KEY>` to unlock unlimited routes, source mapping, SARIF v2.1.0, and Markdown reports.
