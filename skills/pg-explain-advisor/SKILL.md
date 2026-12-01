---
name: pg-explain-advisor
description: Analyze PostgreSQL EXPLAIN (ANALYZE, FORMAT JSON) execution plans and ORM SQL query logs to detect expensive Seq Scans, disk sorts, stale statistics, high-loop Nested Loops, and N+1 bursts, emitting exact CREATE INDEX CONCURRENTLY DDL.
version: "1.0.0"
---

# Postgres Explain Advisor Workflow

1. Capture `EXPLAIN (ANALYZE, BUFFERS, FORMAT JSON) <query>` into a JSON file, or export ORM SQL query logs.
2. Run `pg-explain-advisor --explain plan.json --orm-log queries.log` or invoke `analyze_pg_explain` MCP tool.
3. Review generated `CREATE INDEX CONCURRENTLY` DDL and apply via your zero-downtime migration pipeline.
