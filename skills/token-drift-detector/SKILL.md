---
name: token-drift-detector
description: Compares live computed DOM colors, typography, and border-radii against Tailwind config, CSS custom properties, or W3C tokens.json and suggests nearest approved tokens.
version: "1.0.0"
---

# #28 Token-Drift-Detector — Live DOM vs Tailwind/CSS-Variables Design-Token Auditor

## CLI Usage
```bash
npx token-drift-detector --url http://localhost:3000 --project .
```

## MCP Server (`token-drift-detector-mcp`)
Exposed MCP tools: `audit_token_drift`.

## Recommended Agent Workflow
1. Run `audit_token_drift` with `url` and `projectDir` (or `--tokens` / `--css` / `--tailwind`).
2. Replace flagged rogue hex colors using the nearest approved token recommendation (Euclidean RGB distance).
3. Align stray font families and border radii to your design system scale.

## Licensing
Runs immediately in Free Demo Tier on localhost / single files. Activate a Pro or Master Suite key once with `webqa license activate <KEY>` to unlock unlimited routes, source mapping, SARIF v2.1.0, and Markdown reports.
