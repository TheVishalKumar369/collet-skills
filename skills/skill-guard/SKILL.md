---
name: skill-guard
description: Pre-install security scanner for SKILL.md, CLAUDE.md, AGENTS.md, and bundled helper scripts. Use whenever auditing a third-party AI agent skill, checking for Trojan Unicode, prompt injection, credential exfiltration, or destructive shell commands before installing or running a skill.
version: "1.0.0"
---

# SkillGuard — AI Agent Skill Security Scanner

Use `@agentguard/skill-guard` to audit any third-party `SKILL.md`, `CLAUDE.md`, `AGENTS.md`, or bundled helper script (`.sh`, `.py`, `.js`, `.ts`, `.ps1`, `.rb`) before trusting or executing it.

## When to Trigger

- Before installing or enabling a new skill in `~/.claude/skills` or `.claude/skills`
- When reviewing untrusted `CLAUDE.md` or `AGENTS.md` files in a cloned repository
- When auditing helper scripts bundled inside a skill directory
- In CI pipelines to block malicious skill pull requests (`--fail-on high` + SARIF upload)

## MCP Tools

1. `scan_skill({ path, format?, recursive? })` — Scans a file or skill folder and returns a 0–100 Trust Score, `SAFE` / `REVIEW` / `DANGEROUS` verdict, and line-level findings with remediations.
2. `scan_installed_skills({ cwd?, includeGlobal?, includeProject? })` — Audits installed skills in `~/.claude/skills` and `.claude/skills`.
3. `manage_license({ action, licenseKey? })` — Checks status, activates, or deactivates a SkillGuard Pro / AgentGuard Suite Pro license.

## CLI Usage

```bash
# Scan a single skill folder or SKILL.md
npx @agentguard/skill-guard scan ./path/to/skill

# Pro: Recursive scan of installed skills with SARIF v2.1.0 output and CI gate
npx @agentguard/skill-guard scan --recursive --format sarif --fail-on high

# Manage license
npx @agentguard/skill-guard license status
npx @agentguard/skill-guard license activate <LICENSE_KEY>
```

## Interpreting Trust Scores

- **80–100 (`SAFE`)**: No critical/high threats detected.
- **50–79 (`REVIEW`)**: Suspicious patterns found; review every flagged line before trusting.
- **0–49 (`DANGEROUS`)**: High-confidence malicious patterns (Trojan Unicode, prompt injection, credential exfiltration, or destructive shell commands). Do not install.
