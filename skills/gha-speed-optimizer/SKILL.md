---
name: gha-speed-optimizer
description: Audit .github/workflows/*.yml for missing concurrency cancel-in-progress, missing timeout-minutes, missing setup-node/python/go cache, missing paths-ignore, missing least-privilege permissions, outdated/unpinned actions, sequential job bottlenecks, and script injection vulnerabilities.
version: "1.0.0"
---

# GitHub Actions Speed & Security Optimizer Workflow

1. Run `gha-speed-optimizer .github/workflows --patch` or invoke `audit_gha_workflow` MCP tool.
2. Review the estimated CI minute savings and optimized YAML patch before committing changes.
