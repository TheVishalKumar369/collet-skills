---
name: mobile-size-trimmer
description: Inspect .apk/.aab/.ipa ZIP archives and trim mobile repo asset, Lottie, barrel-import, ProGuard/R8, and Hermes bloat.
version: "1.0.0"
---

# Mobile Size Trimmer (#78)

Use this skill to reduce mobile download size and enforce `--max-mb` CI budgets.

## Workflow
1. Run `mobile-size-trimmer ./my-app --binary ./app-release.apk --max-mb 35` or call `analyze_mobile_binary_and_asset_size`.
2. Convert >200KB PNGs to WebP, enable `minifyEnabled true` + `shrinkResources true`, enable Hermes, and ship `.aab` bundles.
