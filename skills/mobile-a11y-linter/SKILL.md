---
name: mobile-a11y-linter
description: Automated VoiceOver, TalkBack, Dynamic Type, and tap-target accessibility linting for React Native (TSX) and Flutter (Dart).
version: "1.0.0"
---

# Mobile A11y Linter (#80)

Use this skill to catch native mobile accessibility violations that browser `axe-core` cannot inspect.

## Workflow
1. Run `mobile-a11y-linter ./my-app --format sarif` or invoke `lint_mobile_accessibility`.
2. Add missing `accessibilityLabel`/`accessibilityRole` (RN), `tooltip:` / `Semantics(label: ...)` (Flutter), remove `allowFontScaling={false}` / `TextScaler.noScaling`, and enforce >= 44pt/48dp tap targets.
