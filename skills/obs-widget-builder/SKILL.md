---
name: obs-widget-builder
description: Generate zero-server self-contained animated HTML/CSS/JS OBS Browser Source widgets (countdown, sub-goal, lower-third, alert-card, stream-stats) plus preview-all.html.
version: "1.0.0"
---

# OBS Widget Builder (#85)

## CLI Workflow
`obs-widget-builder build --config widget-config.json --out ./obs-overlays`

## MCP Tools
- `build_obs_widgets`: Exports standalone transparent-background `.html` widgets with zero external CDN dependencies and a `preview-all.html` visual launcher.
