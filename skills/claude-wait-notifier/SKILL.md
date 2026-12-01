---
name: claude-wait-notifier
description: Configure and troubleshoot zero-hang Claude Code hook notifications for OS Desktop, ntfy.sh, Telegram, Discord, and Slack with turn duration tracking.
version: "1.0.0"
---

# Claude Wait Notifier Skill

Use `@agentguard/claude-wait-notifier` whenever a user wants notifications when Claude Code pauses for permission, goes idle waiting for input, or finishes a long turn.

## Quick Setup

1. Install Claude Code hooks (`Notification`, `Stop`, `UserPromptSubmit`) non-destructively into `~/.claude/settings.json`:
   ```bash
   npx -y @agentguard/claude-wait-notifier init
   ```

2. Configure one or more notification channels in `~/.agentguard/notifier.json`:
   ```bash
   claude-wait-notifier config set ntfy.topic my-claude-alerts
   claude-wait-notifier config set enabledChannels desktop,ntfy
   ```

3. Verify delivery with a synthetic test notification:
   ```bash
   claude-wait-notifier test
   ```

## Supported Channels

- **Desktop**: `notify-send` (Linux), `osascript` (macOS), PowerShell Toast (Windows) — zero shell interpolation, graceful headless fallback.
- **ntfy.sh**: `POST <server>/<topic>` with `Title`, `Priority`, and `Tags` headers.
- **Telegram**: `POST <apiBaseUrl>/bot<token>/sendMessage` with `{ chat_id, text }`.
- **Discord**: `POST <webhookUrl>` with `{ content }`.
- **Slack**: `POST <webhookUrl>` with `{ text }`.

## Free vs Pro Features

| Feature | Free | Pro / Suite |
| --- | --- | --- |
| OS Desktop Toast | Yes | Yes |
| Webhook Channels | Up to 1 | Unlimited |
| Turn Duration Tracking (`UserPromptSubmit` -> `Stop`) | Yes | Yes |
| Quiet Hours Suppression (including overnight e.g. `22:00-07:00`) | No | Yes |
| Anti-Spam `minTurnSeconds` Filter | No | Yes |
| Per-Project Channel Routing (`projectRouting`) | No | Yes |

Activate Pro or AgentGuard Suite license:
```bash
claude-wait-notifier license activate <YOUR_KEY>
```
