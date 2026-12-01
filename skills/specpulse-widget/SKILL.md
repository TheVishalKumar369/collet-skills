---
name: specpulse-widget
description: White-label 2027 AAA PC readiness & bottleneck Shadow-DOM widget + WP .zip.
version: "1.0.0"
---

# SpecPulse 2027 PC Readiness Widget (#91)

Embeddable zero-dependency Shadow-DOM Web Component (<specpulse-widget>) and CLI/MCP engine with 40+ 2026–2027 CPUs, 40+ GPUs, 4 engine profiles, resolution-aware bottleneck math, VRAM cliff warnings, store/Amazon upgrade cards, and 1-click WordPress Plugin .zip export.

## Quick CLI Usage

```bash
npx @bizguard/specpulse-widget evaluate --cpu r7-9800x3d --gpu rtx-4060 --resolution 1440p
```

## MCP Server

Register `specpulse-widget-mcp` in `.mcp.json` to expose: `evaluate_pc_readiness`, `compile_specpulse_widget`.

## Licensing

- Set `COLLET_LICENSE_KEY` or run `bizguard license activate <KEY>` (stored in `~/.collet/licenses.json`).
- Full Pro features & license key -> https://collet-jade.vercel.app/products/specpulse-widget
