---
version: "1.0.0"
name: sqli-ast-scanner
description: Detect raw SQL injection in Prisma ($queryRawUnsafe), Drizzle (sql.raw), Knex, TypeORM, pg, and Python DB drivers using TypeScript Compiler API AST analysis while ignoring safe tagged templates.
---

# SQLi AST Scanner (#19) — Agent Workflow

## When to Use
- Auditing TypeScript/JavaScript ORMs (Prisma, Drizzle, Knex, TypeORM, pg) and Python database queries for unparameterized SQL interpolation.

## Workflow
1. **Run AST Scan:**
   ```bash
   secguard sqli . --format sarif
   ```
2. **Remediate:** Replace `$queryRawUnsafe` / `sql.raw` / concatenated `.query()` / Python f-strings with safe parameterized queries (`prisma.$queryRaw\`...\``, Drizzle `sql\`...\``, or `$1`/`%s` bind parameters) and re-run.
