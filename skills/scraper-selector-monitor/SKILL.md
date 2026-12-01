---
name: scraper-selector-monitor
description: Detect web scraper CSS selector drift, empty extractions, and regex mismatches while proposing resilient fallback selectors.
version: "1.0.0"
---

# Scraper Selector Monitor (#89)

## CLI Workflow
`scraper-selector-monitor check --config selectors.json --snapshots ./dom-baselines --ci`

## MCP Tools
- `check_scraper_selectors`: Fetches target URLs (HTTP/Cheerio or Playwright), flags `BROKEN_SELECTOR`, `EMPTY_EXTRACTION`, and `PATTERN_MISMATCH`, and proposes top 3 stable fallback selectors penalizing hashed CSS-in-JS classes.
