---
name: mcp-doctor
description: Audit MCP server configurations (.mcp.json, ~/.claude.json, ~/.cursor/mcp.json) and Streamable-HTTP endpoints for startup token bloat, unsafe tool annotations (readOnlyHint/destructiveHint mismatches), missing parameter docs, and MCP 2026-07-28 stateless compliance.
version: "1.0.0"
---

# MCP Doctor Skill

Use `mcp-doctor` whenever the user asks to audit MCP servers, debug slow or bloated AI agent startup context, validate MCP tool annotations, or verify MCP `2026-07-28` Streamable-HTTP compliance.

## Available MCP Tools (`mcp-doctor-mcp`)

1. **`audit_mcp_configs`**
   - Discovers `.mcp.json`, `~/.claude.json`, and `~/.cursor/mcp.json` (or accepts an explicit `configPath` or `url`).
   - Reports startup token burn per server and per tool, unsafe `readOnlyHint` / `destructiveHint` annotations, missing JSON Schema parameter descriptions/types, dirty stdout framing, and MCP `2026-07-28` Streamable-HTTP compliance.
2. **`inspect_mcp_server`**
   - Probes a single stdio (`command`, `args`, `env`) or HTTP (`url`, `headers`) MCP server directly without modifying any config file.
3. **`manage_license`**
   - Activates, checks status of, or deactivates a Dodo Payments `mcp-doctor` Pro or AgentGuard Suite license key.

## CLI Quick Reference

```bash
# Auto-discover local MCP configs and audit
mcp-doctor audit

# Audit a specific config file and output Markdown
mcp-doctor audit --config .mcp.json --markdown

# Audit a remote Streamable-HTTP MCP server directly (Pro)
mcp-doctor audit --url https://mcp.example.com/mcp --json

# Manage Pro / AgentGuard Suite license
mcp-doctor license activate <KEY>
mcp-doctor license status
mcp-doctor license deactivate
```

## Remediation Workflow

1. Run `audit_mcp_configs` (or `mcp-doctor audit --markdown`).
2. Fix **CRITICAL** findings first:
   - `READONLY_HINT_MISMATCH`: Set `annotations.readOnlyHint: false` on mutating tools.
   - `HTTP_CORS_WILDCARD` / `HTTP_CORS_UNTRUSTED_REFLECTION`: Enforce an explicit `Origin` allowlist and return HTTP `403` for untrusted origins.
3. Fix **HIGH** findings:
   - `MISSING_DESTRUCTIVE_HINT`: Add `annotations.destructiveHint: true` to destructive/exec/deploy tools.
   - `SERVER_TOKEN_BLOAT`: Trim verbose descriptions/schemas or wrap heavy servers with ContextSlim lazy tool discovery.
   - `HTTP_STATELESS_REQUIRED`: Support stateless JSON-RPC execution without mandatory `Mcp-Session-Id`.
4. Consult `references/mcp-2026-07-28.md` for exact `2026-07-28` protocol requirements.
