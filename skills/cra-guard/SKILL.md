---
version: "1.0.0"
name: cra-guard
description: Generate CycloneDX 1.5 and SPDX 2.3 SBOMs from package-lock.json, pnpm-lock.yaml, requirements.txt, and Dockerfiles, check OSV.dev CVEs, and export EU Cyber Resilience Act (CRA) & ENISA incident documentation packs.
---

# CRA Guard (#12) — Agent Workflow

## When to Use
- Preparing an EU Cyber Resilience Act (CRA) Technical File, SBOM, or security.txt disclosure policy.
- Auditing pinned dependency hygiene and known OSV.dev CVEs.

## Workflow
1. **Run CRA & SBOM Audit:**
   ```bash
   secguard cra . --check-osv --out-dir ./cra-output --format markdown
   ```
2. **Review Generated Artifacts (Pro):**
   - `sbom.cdx.json` (CycloneDX v1.5) and `sbom.spdx.json` (SPDX 2.3)
   - `CRA-TECHNICAL-FILE.md`, `VULNERABILITY-DISCLOSURE-POLICY.md`, and `ENISA-INCIDENT-TEMPLATES.md`
3. **Remediate:** Pin unpinned versions (`*`, `latest`, `FROM node:latest`) and upgrade vulnerable packages to their fixed versions.
