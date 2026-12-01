---
name: podcast-repurposer
description: Turn a local podcast audio/video and SRT/VTT transcript into 5 viral hook clips, YouTube chapters, newsletter draft, and carousel slides offline.
version: "1.0.0"
---

# Podcast Repurposer (#82)

## CLI Workflow
`podcast-repurposer repurpose --media episode.mp4 --transcript episode.srt --out ./repurposed --title "Episode 42"`

## MCP Tools
- `repurpose_podcast`: Deterministically scores hook moments (curiosity openers, numerical hooks, contrast words, pacing), cuts 1080x1920 clips with `.ass` captions, and writes `youtube-chapters.txt`, `newsletter-draft.md`, and `carousel-slides.json`/`.md`.
