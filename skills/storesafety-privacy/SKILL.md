---
name: storesafety-privacy
description: Audit Apple PrivacyInfo.xcprivacy and Google Play Data Safety SDK drift across React Native, Expo, iOS, Android, and Flutter apps.
version: "1.0.0"
---

# StoreSafety Privacy Auditor (#71)

Use this skill before App Store or Google Play submission whenever SDKs are added or upgraded.

## Workflow
1. Run `storesafety-privacy <projectDir> --format markdown` or invoke the MCP tool `audit_mobile_privacy_manifests`.
2. Review every undeclared `NSPrivacyAccessedAPITypes` category and `NSPrivacyCollectedDataTypes` entry.
3. On Pro tier, export merge-ready XML with `--write-xml ios/PrivacyInfo.xcprivacy` and Play Data Safety CSV rows with `--write-csv play-data-safety.csv`.
4. Re-run with `--ci` to verify a 100/100 privacy readiness score.
