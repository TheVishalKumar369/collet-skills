---
name: token-budget
description: Measure and enforce AI coding agent context token budgets across CLAUDE.md, AGENTS.md, .cursorrules, .cursor/rules, SKILL.md, and .mcp.json files, including git branch token deltas and GitHub Actions CI enforcement.
version: "1.0.0"
---

# Token Budget Enforcer (`@agentguard/token-budget`)

Use this skill whenever the user wants to audit, slim down, or CI-gate the token overhead of AI agent context files (`CLAUDE.md`, `AGENTS.md`, `.cursorrules`, `.cursor/rules/**`, `**/SKILL.md`, `.mcp.json`).

## When to Use

- Before merging PRs that edit `CLAUDE.md`, `AGENTS.md`, `.cursorrules`, Cursor rules, skill files, or MCP configs.
- When an AI coding agent hits context degradation or slow responses due to bloated always-loaded instructions.
- When setting up automated GitHub Actions checks to prevent context bloat regressions.

## Commands

### 1. Measure current repository token budget

```bash
npx @agentguard/token-budget check . --strict
```

- Exits `0` when all categories and total tokens are within budget.
- Exits `1` under `--strict` when any budget is exceeded.

### 2. Compute exact PR token delta against a base branch (Pro)

```bash
npx @agentguard/token-budget check . --diff-base main --markdown
```

Outputs a PR-comment-ready Markdown table with per-file base tokens, current tokens, and exact `+N tokens added in this PR` delta.

### 3. Scaffold `.tokenbudget.json`

```bash
npx @agentguard/token-budget init .
```

Creates `.tokenbudget.json` with default thresholds:

- `maxAlwaysLoadedTokens`: `4000`
- `maxSkillFileTokens`: `2500`
- `maxMcpConfigTokens`: `1500`
- `maxTotalTokens`: `8000`

### 4. Generate GitHub Actions CI workflow (Pro)

```bash
npx @agentguard/token-budget init-ci .
```

Writes `.github/workflows/token-budget.yml` running `npx -y @agentguard/token-budget check --strict`.

## Remediation Guidance

When a check fails:

1. **Always-Loaded Tax (`CLAUDE.md`, `AGENTS.md`, `.cursorrules`, `.cursor/rules/**`)**: Move rarely-needed domain instructions out of always-loaded files into on-demand `skills/<name>/SKILL.md` files.
2. **On-Demand Skills (`**/SKILL.md`)**: Keep each `SKILL.md` focused and under `maxSkillFileTokens` by moving large reference tables or templates to separate `references/` files.
3. **MCP Config Overhead (`.mcp.json`)**: Remove unused MCP servers or trim verbose tool/environment definitions.
