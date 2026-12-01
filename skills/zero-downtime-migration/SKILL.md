---
name: zero-downtime-migration
description: Lint Prisma, Drizzle, Supabase, Alembic, and raw SQL migrations for table-locking PostgreSQL DDL (missing CONCURRENTLY, ALTER COLUMN TYPE, missing NOT VALID constraints, volatile defaults, missing lock_timeout, and rolling-deploy-breaking drops/renames).
version: "1.0.0"
---

# Zero-Downtime Migration Guard Workflow

1. Run `zero-downtime-migration <file.sql|dir> --fail-on critical --rewrites` or invoke `lint_sql_migration` MCP tool.
2. Replace unsafe DDL with the emitted Expand-and-Contract safe rewrite SQL before merging PRs.
