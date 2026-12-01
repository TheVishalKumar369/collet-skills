---
name: deeplink-verifier
description: Verify iOS Universal Links (apple-app-site-association) and Android App Links (assetlinks.json) end-to-end against live endpoints and local native configs.
version: "1.0.0"
---

# DeepLink Verifier (#73)

Use this skill whenever deep links open Safari/Chrome instead of the installed mobile app.

## Workflow
1. Run `deeplink-verifier --domain https://yourapp.com --project ./app` or call the MCP tool `verify_mobile_deeplinks`.
2. Eliminate any HTTP 301/302 redirect on `/.well-known/apple-app-site-association` and fix SHA-256 fingerprint formatting in `assetlinks.json`.
3. Verify `applinks:<domain>` in `*.entitlements` and `android:autoVerify="true"` in `AndroidManifest.xml`.
