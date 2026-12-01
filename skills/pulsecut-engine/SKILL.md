---
name: pulsecut-engine
description: Local News/Article to 1080x1920 Viral Shorts FFmpeg Engine with Breaking News PNG Card and Karaoke .ass Subtitles.
version: "1.0.0"
---

# PulseCut Engine (#81)

## When to Use
Use this tool when converting an article URL or local script + clips + voiceover into a vertical 9:16 Short for YouTube Shorts, TikTok, or Instagram Reels locally without cloud rendering fees.

## CLI Workflow
1. Scrape an article (optional): `pulsecut-engine scrape <url>`
2. Render a Short: `pulsecut-engine render --script script.json --out short.mp4 --mode blur-pad --preset breaking-news`

## MCP Tools
- `scrape_article`: Extracts headline, domain, and narration bullets from an article URL.
- `render_short`: Generates Breaking News PNG card (`@resvg/resvg-js`), `.ass` karaoke subtitles, and renders the vertical MP4 via `ffmpeg-static`.
