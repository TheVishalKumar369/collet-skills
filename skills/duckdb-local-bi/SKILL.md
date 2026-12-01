---
name: duckdb-local-bi
description: Privacy-first local CSV/JSONL/Parquet SQL profiler, read-only SQL runner, and standalone HTML/SVG BI chart exporter.
version: "1.0.0"
---

# DuckDB Local BI (#90)

## CLI Workflow
- Profile: `duckdb-local-bi profile sales.csv`
- Query: `duckdb-local-bi query sales.csv --sql "SELECT region, SUM(revenue) AS total_rev FROM data GROUP BY region ORDER BY total_rev DESC"`
- Chart: `duckdb-local-bi chart sales.csv --sql "SELECT region, SUM(revenue) AS total_rev FROM data GROUP BY region" --label region --value total_rev --type bar --out report.html`

## MCP Tools
- `profile_local_dataset`, `query_local_dataset`, `export_bi_chart`
