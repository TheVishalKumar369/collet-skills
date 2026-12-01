---
name: doc-demo-recorder
description: Turn a declarative YAML or JSON walkthrough into a smooth cursor-highlighted Playwright 1080p H.264 MP4 product demo.
version: "1.0.0"
---

# Doc Demo Recorder (#83)

## CLI Workflow
`doc-demo-recorder record --script demo.yml --out product-demo.mp4`

## MCP Tools
- `record_demo`: Launches Playwright Chromium, injects an animated SVG cursor, expanding click ripple, glowing element spotlight, and lower-third captions, then transcodes to `yuv420p` H.264 MP4 via `ffmpeg-static`.
