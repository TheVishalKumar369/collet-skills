---
name: zero-secret
description: Use encrypted zero-knowledge secret proxy tools (zero-secret-mcp) so AI coding agents can call authenticated APIs and CLI tools without ever seeing raw API keys, tokens, or passwords in the LLM context.
version: "1.0.0"
---

# Zero-Secret — Zero-Knowledge Secret Proxy Skill

Use `zero-secret-mcp` whenever you need to call an authenticated HTTP API or run a CLI command that requires credentials (API keys, bearer tokens, database passwords, webhooks).

## Rules

1. **NEVER read `.env` files or ask the user to paste raw secrets into chat.**
2. First call `list_available_secrets` to see which secret names exist and which `allowedDomains` / `allowedCommands` they are scoped to.
3. For authenticated HTTP API calls, use `http_request_with_secret`:
   - `secretName`: name from `list_available_secrets`
   - `url`: must match the secret's `allowedDomains` (exact or `*.domain`)
   - `method`: HTTP method (`GET`, `POST`, `PUT`, `PATCH`, `DELETE`, `HEAD`, `OPTIONS`)
   - `injectAs`: `"bearer"`, `"header:<Header-Name>"`, or `"query:<param>"`
4. For CLI commands requiring a secret in an environment variable, use `run_command_with_secret_env`:
   - `secretName`: name from `list_available_secrets`
   - `command`: executable name whose basename is in `allowedCommands`
   - `args`: array of arguments (executed without a shell)
5. Expect `[REDACTED:SECRET]` placeholders in responses if a remote server or command echoes credentials back — raw, URL-encoded, and Base64-encoded variants are automatically scrubbed.

## Human Setup Commands

If a required secret is not yet configured, instruct the user to run:

```bash
export AGENTGUARD_VAULT_PASSPHRASE="your-strong-passphrase"
zero-secret init
zero-secret set STRIPE_API_KEY --domains api.stripe.com --commands curl,node
```

Pro users can also audit repositories for unguarded `.env` secrets:

```bash
zero-secret scan-env .
```
