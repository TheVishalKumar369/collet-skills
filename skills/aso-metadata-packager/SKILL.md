---
name: aso-metadata-packager
description: Enforce iOS App Store & Google Play metadata character limits, eliminate wasted ASO keywords, and generate framed store screenshots.
version: "1.0.0"
---

# ASO Metadata Packager (#74)

Use this skill before uploading store listings or localized screenshots to App Store Connect and Google Play Console.

## Workflow
1. Run `aso-metadata-packager aso-metadata.json --format markdown` or invoke `audit_aso_metadata_and_screenshots`.
2. Fix any character overflows, spaces after commas in `ios.keywords`, duplicate title/keyword terms, or Play Store policy red flags.
3. On Pro tier, pass `--frame-in raw.png --frame-out framed.png --headline "Your Value Prop"` to generate store-ready framed PNG promo cards.
