---
name: docker-slim-hardener
description: Audit Dockerfiles and .dockerignore for root execution, :latest tags, heavy OS bases, cache-busting COPY . . before dependency install, apt bloat, hardcoded secrets, and generate a hardened multi-stage non-root Dockerfile.
version: "1.0.0"
---

# Docker Slim Hardener Workflow

1. Run `docker-slim-hardener Dockerfile --emit-hardened` or invoke `audit_dockerfile` MCP tool.
2. Inspect findings and review the generated `Dockerfile.hardened` and `.dockerignore` before replacing your production Dockerfile.
