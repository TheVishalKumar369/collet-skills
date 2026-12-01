---
name: batch-social-cropper
description: Batch-convert 16:9 landscape videos into 9:16, 1:1, and 4:5 social formats with blur-pad or center-crop, -14 LUFS loudness normalization, and cover thumbnails.
version: "1.0.0"
---

# Batch Social Cropper (#84)

## CLI Workflow
`batch-social-cropper crop --input ./demos --out ./social-exports --aspects 9:16,1:1,4:5 --mode blur-pad`

## MCP Tools
- `batch_crop_social`: Batch-crops videos, normalizes audio to `-14 LUFS`, strips camera metadata, and exports cover `.jpg` thumbnails.
