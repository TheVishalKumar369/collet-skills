---
name: context-slim
description: Compress N downstream MCP servers into 3 ultra-concise meta-tools (list_capabilities, inspect_tool_schema, invoke_tool) to slash context-window token overhead by 60–95%. Trigger when the user wants to reduce MCP token bloat, benchmark MCP schema size, proxy multiple MCP servers, or wrap .mcp.json.
version: "1.0.0"
---

# context-slim — MCP Context Compression Proxy

`context-slim` (`@agentguard/context-slim`) sits in front of your stdio MCP servers and replaces dozens or hundreds of verbose tool schemas with **3 tiny meta-tools** (< 250 tokens total):

1. `list_capabilities({ query?, server? })` — Returns compact 1-line `server__tool: <=12-word summary` entries.
2. `inspect_tool_schema({ qualifiedName })` — Fetches the full JSON `inputSchema` for only the 1 tool you are about to call.
3. `invoke_tool({ qualifiedName, arguments })` — Transparently routes tool execution to the downstream MCP server.

## Workflow for AI Coding Agents

1. **Discover**: Call `list_capabilities` (optionally filtered by `query` or `server`) to find the `qualifiedName` (`server__tool`).
2. **Inspect**: Call `inspect_tool_schema({ qualifiedName })` once before invoking an unfamiliar tool to see its exact required parameters.
3. **Invoke**: Call `invoke_tool({ qualifiedName, arguments })` to execute the downstream tool and receive its result.

## CLI Commands

```bash
# Start MCP stdio proxy server (reads .agentguard/slim-servers.json or .mcp.json)
context-slim --config .agentguard/slim-servers.json

# Measure raw downstream schema tokens vs context-slim's 3-tool footprint
context-slim --benchmark --config .mcp.json
context-slim --benchmark --config .mcp.json --json

# Wrap an existing .mcp.json into context-slim (Pro)
# Saves .mcp.json.bak, copies original servers to .agentguard/slim-servers.json
context-slim wrap --dir .

# Manage license
context-slim license activate <KEY>
context-slim license status
context-slim license deactivate
```

## Free vs Pro Tier

- **Free**: Proxies 1 downstream MCP server + full `--benchmark` reporting.
- **Pro** (`pdt_context_slim_pro` or `pdt_agentguard_suite_pro`): Proxies unlimited downstream MCP servers + `context-slim wrap` automatic `.mcp.json` rewriting.
