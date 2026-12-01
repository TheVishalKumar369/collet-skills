---
name: vibediff-gate
description: Audit AI-generated git diffs and PR branches for hallucinated/slopsquatted packages, silent error swallowing, type suppressions, debug leftovers, and untested large PRs. Trigger before opening a PR or merging AI-authored code.
version: "1.0.0"
---

# VibeDiff Gate Skill

Use `vibediff-gate` (CLI or `vibediff-gate-mcp` MCP server) to audit staged changes or full branch diffs before committing or opening a pull request.

## When to Trigger

- Before creating a PR or committing AI-generated code
- When reviewing large diffs for missing test coverage
- When auditing newly introduced npm or PyPI imports for slopsquatting / hallucinated package names
- When checking for silent `catch {}`, `as any`, `@ts-ignore`, `@ts-nocheck`, `eslint-disable`, `console.log`, `debugger`, or `TODO`/`FIXME` leftovers

## MCP Tools

1. **`analyze_diff`**
   - Runs full diff analysis on staged changes (Free) or `<base>...HEAD` branch diffs (Pro).
   - Computes PR Risk Score (`0–100`), test-to-source ratio, hygiene findings, and dependency findings.
   - Set `verifyRegistry: true` (Pro) to verify newly imported npm/PyPI packages against live registries.
   - Set `markdown: true` (Pro) to generate a GitHub PR Review comment.

2. **`verify_dependencies`**
   - Audits newly added JS/TS and Python imports against `package.json`, `pyproject.toml`, and `requirements.txt`.
   - With `verifyRegistry: true` (Pro), catches HTTP 404 hallucinated/slopsquatted packages.

3. **`manage_license`**
   - Actions: `activate`, `status`, `deactivate`.

## CLI Quick Reference

```bash
# Audit staged changes (Free)
vibediff-gate check --staged

# Audit full branch diff vs main with registry slopsquatting check & PR markdown (Pro)
vibediff-gate check --base main --verify-registry --markdown --fail-on high

# JSON output for CI pipelines
vibediff-gate check --base main --json --fail-on critical

# License management
vibediff-gate license activate <KEY>
vibediff-gate license status
vibediff-gate license deactivate
```

## Remediation Workflow

1. **Critical (`dep-slopsquat-*`)**: Immediately remove hallucinated packages that 404 on npm/PyPI. Replace with verified dependencies.
2. **High (`dep-undeclared-*`, `hygiene-empty-catch`, `hygiene-debugger`, `hygiene-ts-nocheck`, `risk-large-pr-no-tests`)**: Declare legitimate dependencies in manifests, handle errors in `catch` blocks, remove `debugger`/`@ts-nocheck`, and add tests for large PRs (>300 source lines).
3. **Medium/Low (`hygiene-as-any`, `hygiene-ts-ignore`, `hygiene-eslint-disable`, `hygiene-console-log`, `hygiene-todo`)**: Clean up debug logs, type suppressions, and leftover TODOs before merge.
