---
name: k8s-crashdoctor
description: Diagnose Kubernetes CrashLoopBackOff, OOMKilled (exit 137), ImagePullBackOff, missing ConfigMap/Secret refs, and aggressive liveness probes with reviewable strategic merge patch YAML.
version: "1.0.0"
---

# Kubernetes CrashDoctor Workflow

1. Collect read-only inputs: Deployment/Pod YAML manifests, `kubectl describe pod <name>` output, or `kubectl get events -o json`.
2. Run `k8s-crashdoctor` (or invoke the `diagnose_k8s_crash` MCP tool).
3. Review findings prioritized by severity (`critical` -> `low`) and inspect the generated Strategic Merge Patch YAML.
4. Never auto-apply patches without human review; apply manually via `kubectl patch --dry-run=server` first.
