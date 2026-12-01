---
name: push-payload-debugger
description: Debug APNs 4KB byte limits, silent background push headers, FCM v1 data types, and iOS/Android push permissions.
version: "1.0.0"
---

# Push Payload Debugger (#76)

Use this skill before shipping APNs or FCM push notification payloads.

## Workflow
1. Run `push-payload-debugger --payload apns.json --project ./my-app` or call `debug_mobile_push_payloads`.
2. Ensure APNs payloads stay <= 4096 UTF-8 bytes, silent pushes omit `alert/sound/badge`, and FCM v1 `data` values are strictly strings.
3. Verify `UIBackgroundModes: remote-notification` (iOS) and `POST_NOTIFICATIONS` (Android 13+).
