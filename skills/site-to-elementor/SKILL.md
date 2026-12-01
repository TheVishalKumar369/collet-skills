---
name: site-to-elementor
description: Convert semantic HTML/CSS files or URLs into valid Elementor Flexbox Container JSON templates (version 0.4) with unique 7-char hex IDs and schema validation.
version: "1.0.0"
---

# site-to-elementor (#41)

## Workflow

1. Run `site-to-elementor --input ./page.html --output ./template.json` (or invoke MCP tool `convert_to_elementor`).
2. Inspect `validation.valid` and `stats` (`containers`, `widgets`, `extractedColors`, `extractedFonts`).
3. Import the resulting JSON in WordPress Admin -> **Templates -> Saved Templates -> Import Templates**.
