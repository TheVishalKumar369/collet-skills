---
version: "1.0.0"
name: jwt-session-auditor
description: Audit JWT tokens for alg:none, weak HS256 secrets, missing/long exp, and payload PII; inspect Set-Cookie flags (HttpOnly, Secure, SameSite) and verify post-logout token revocation.
---

# JWT Session Auditor (#17) — Agent Workflow

## When to Use
- Reviewing custom JWT authentication, session cookie security flags, or logout token invalidation on localhost.

## Workflow
1. **Audit Static JWT:**
   ```bash
   secguard jwt --token "<JWT>"
   ```
2. **Audit Live Cookies & Post-Logout Revocation (Pro, localhost-locked):**
   ```bash
   secguard jwt --login-url http://localhost:3000/api/login --logout-url http://localhost:3000/api/logout --protected-url http://localhost:3000/api/me
   ```
3. **Remediate:** Enforce strong 256-bit+ secrets or RS256/ES256, short access-token TTLs, `HttpOnly; Secure; SameSite=Lax`, and server-side revocation on logout.
