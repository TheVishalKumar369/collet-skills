---
name: native-build-doctor
description: Diagnose Expo, React Native, Android Gradle/AGP, CocoaPods, and Flutter build failures and Play/App Store SDK version rejections.
version: "1.0.0"
---

# Native Build Doctor (#72)

Use this skill when a mobile build fails in Gradle, Xcode/CocoaPods, Expo, or Flutter, or before store submission to verify SDK floors.

## Workflow
1. Run `native-build-doctor <projectDir> --log build.log` or call the MCP tool `diagnose_native_mobile_build`.
2. Apply the generated `patchPlans` for `targetSdkVersion >= 35`, Expo/RN peer versions, Podfile iOS target / static frameworks, and Gradle/JDK conflicts.
3. Re-run with `--ci` to ensure zero critical build/SDK blockers.
