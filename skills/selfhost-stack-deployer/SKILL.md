---
name: selfhost-stack-deployer
description: Scaffold hardened self-hosted VPS Docker Compose stacks (n8n-postgres, postiz, ollama-openwebui, umami-analytics, postgres-redis-api) with Caddy HTTPS and R2/S3 backup scripts, or audit existing docker-compose.yml files for exposed DB ports and hardcoded secrets.
version: "1.0.0"
---

# Self-Host Stack Deployer Workflow

1. Audit an existing compose file: `selfhost-stack-deployer validate docker-compose.yml`.
2. Scaffold a hardened stack: `selfhost-stack-deployer scaffold n8n-postgres --domain n8n.example.com --out ./stack`.
3. Review generated `docker-compose.yml`, `Caddyfile`, `.env.example`, `scripts/backup-to-r2.sh`, and `PREFLIGHT-CHECKLIST.md` before deploying on your VPS.
