---
name: rule-enforcer
description: Turn CLAUDE.md and AGENTS.md directives into deterministic PreToolUse hooks for Claude Code and Cursor with exit-code-2 enforcement.
version: "1.0.0"
---

# Rule Enforcer (`@agentguard/rule-enforcer`)

Use this skill whenever the user wants to enforce repository rules deterministically (blocking force pushes, protecting `.env*` or `supabase/migrations/**`, enforcing `pnpm`, or guarding `main` branch edits) rather than relying on LLM instruction-following alone.

## Workflow

1. **Initialize or extract rules**:
   - Extract directly from existing instructions:
     ```bash
     npx -y @agentguard/rule-enforcer extract CLAUDE.md --write
     ```
   - Or initialize starter rules (or Pro presets `nextjs-safe` / `supabase-safe`):
     ```bash
     npx -y @agentguard/rule-enforcer init
     ```
2. **Install IDE hooks non-destructively**:
   ```bash
   npx -y @agentguard/rule-enforcer install
   ```
   Merges a `PreToolUse` matcher (`Bash|Edit|Write|MultiEdit|Read`) into `.claude/settings.json` and `.cursor/hooks.json` without overwriting existing user hooks.
3. **Verify rules**:
   - Run `npx -y @agentguard/rule-enforcer list` or call the `test_tool_call` MCP tool to simulate `Bash` / `Edit` / `Read` calls.

## Rule Types (`.agentguard/rules.json`)

- `block_bash_regex` — blocks matching shell commands (`git push --force`, `rm -rf /`, `DROP TABLE`)
- `protect_paths` — blocks glob patterns on `Edit`, `Write`, `MultiEdit`, `Read` (`.env*`, `supabase/migrations/**`, `pnpm-lock.yaml`)
- `require_branch_guard` — blocks edits and/or git commands on protected branches (`main`, `master`, `production`)
- `require_package_manager` — enforces a single package manager (`pnpm`, `npm`, `yarn`, or `bun`)

## Deterministic Deny Contract

When `rule-enforcer check-hook` detects a violation from `stdin` JSON (`{ tool_name, tool_input, cwd }`), it writes:

```text
[RuleEnforcer] Blocked by <ruleId>: <reason>
```

to `stderr` and exits with code **`2`** (Claude Code's deterministic PreToolUse deny contract). Safe calls exit **`0`**.
