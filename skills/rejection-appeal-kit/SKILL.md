---
name: rejection-appeal-kit
description: Turn Apple App Review and Google Play rejection emails into automated codebase checks, REJECTION-FIX-CHECKLIST.md, and Reviewer Appeal Drafts.
version: "1.0.0"
---

# Rejection Appeal Kit (#79)

Use this skill when an app receives an Apple App Review or Google Play policy rejection, or proactively before submission.

## Workflow
1. Run `rejection-appeal-kit ./my-app --guideline 5.1.1(v) --write-checklist REJECTION-FIX-CHECKLIST.md` or invoke `diagnose_store_rejection_and_draft_appeal`.
2. Fix any flagged missing Delete Account flow or vague `Info.plist` `NS*UsageDescription` strings.
3. Review and paste the generated non-combative Reviewer Resolution Note into App Store Connect.
