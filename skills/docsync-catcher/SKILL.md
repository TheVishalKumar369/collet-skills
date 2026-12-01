---
name: docsync-catcher
description: Detect documentation drift across README.md, AGENTS.md, CLAUDE.md, SKILL.md, OpenAPI specs, and .env.example against real source code. Trigger whenever verifying docs before PRs, auditing stale AGENTS.md/CLAUDE.md references, checking undocumented API routes or env vars, or generating doc sync patches.
version: "1.0.0"
---

# DocSync Catcher Skill

Use `@agentguard/docsync-catcher` to keep repository documentation (`README.md`, `AGENTS.md`, `CLAUDE.md`, `skills/**/SKILL.md`, `openapi.{json,yaml,yml}`, and `.env.example`) synchronized with actual source code.

## When to Trigger

- After adding, renaming, or deleting source files, API routes, npm scripts, or environment variables.
- Before opening a pull request or cutting a release.
- When an AI coding agent encounters stale paths in `AGENTS.md` or `CLAUDE.md`.

## MCP Tools

1. `scan_doc_drift`: Scan a repository directory and return a Markdown or JSON report of:
   - `dead_path`: File/folder paths in docs that no longer exist on disk.
   - `undocumented_route`: Next.js App Router, Express/Fastify/Hono, or FastAPI routes missing from docs/OpenAPI.
   - `undocumented_env`: Environment variables (`process.env.*`, `os.getenv`, `os.environ`) missing from `.env.example`.
   - `ghost_route`: Documented API routes in Markdown or OpenAPI that were removed from code.
   - `ghost_script`: Documented `npm run` / `pnpm run` / `yarn` scripts missing from `package.json`.
2. `generate_patch_plan`: (Pro) Generate ready-to-apply Markdown and `.env.example` patch blocks.
3. `manage_license`: Activate, check status, or deactivate an AgentGuard Pro license key.

## CLI Workflow

```bash
# Quick Markdown drift scan
npx docsync-catcher scan .

# Machine-readable JSON output
npx docsync-catcher scan . --json

# Generate patch plan & enforce zero drift in CI (Pro)
npx docsync-catcher scan . --markdown --patch-plan --fail-on-drift
```
