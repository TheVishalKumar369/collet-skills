---
name: worktree-guard
description: Detect file overlaps, high-risk lockfile collisions, and non-destructive 3-way merge conflicts across parallel git worktrees, and coordinate agent file scopes via an advisory claim registry.
version: "1.0.0"
---

# worktree-guard Skill

Use `worktree-guard` whenever multiple AI coding agents or parallel sessions are operating in separate `git worktree` checkouts of the same repository.

## When to Trigger

- Before editing shared modules, lockfiles (`package-lock.json`, `pnpm-lock.yaml`, `yarn.lock`, `bun.lock`, `Cargo.lock`, `poetry.lock`), or core config files in a worktree.
- Before opening a PR or merging a worktree branch back into `main`.
- When coordinating parallel subagents working on different branches of the same repository.

## MCP Tools

1. **`scan_worktrees`** (`{ cwd?, baseBranch? }`)
   - Lists active git worktrees and reports files modified across 2 or more worktrees (both committed `baseBranch...HEAD` diffs and uncommitted working tree edits).
   - Flags lockfile overlaps as `HIGH` severity.
2. **`check_merge_conflicts`** (`{ cwd?, branchA?, branchB? }`) — *Pro*
   - Runs a non-destructive 3-way merge dry-run (`git merge-tree --write-tree` on git >= 2.38, falling back to legacy `git merge-tree`) without modifying any working tree or index.
   - Omit `branchA`/`branchB` to check every pairwise combination of active worktrees.
3. **`claim_scope`** (`{ cwd?, agentId, worktree?, patterns, strict? }`) — *Pro*
   - Registers advisory file/glob scope claims in `<git-common-dir>/.worktree-claims.json` so all worktrees share a single claim registry.
   - Reports overlapping claims held by other agents.
4. **`release_scope`** (`{ cwd?, agentId, patterns? }`) — *Pro*
   - Releases all or selected patterns claimed by `agentId` once edits are complete.
5. **`manage_license`** (`{ action, licenseKey? }`)
   - Activate, inspect status of, or deactivate a `worktree-guard` Pro or AgentGuard Suite license.

## Recommended Multi-Agent Workflow

1. Call `claim_scope` with your `agentId` and target glob patterns (e.g. `["src/auth/**"]`) before starting work. If `hasConflicts` is true, coordinate with or avoid the overlapping scope.
2. Periodically call `scan_worktrees` to verify no other worktree is concurrently modifying the same files or lockfiles.
3. Before finishing, call `check_merge_conflicts` to verify your branch merges cleanly against other active worktree branches.
4. Call `release_scope` when your task is complete.

## CLI Equivalents

```bash
worktree-guard scan --base main
worktree-guard conflicts
worktree-guard claim --agent agent-a --patterns "src/auth/**,tests/auth/**"
worktree-guard claims
worktree-guard release --agent agent-a
worktree-guard license status
```
