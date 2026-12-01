---
version: "1.0.0"
name: tenant-guard
description: Audit Supabase SQL migrations for missing Row Level Security (RLS) or overly permissive policies, and run localhost-locked dual-session Cross-Tenant BOLA/IDOR probes.
---

# Tenant Guard (#11) — Agent Workflow

## When to Use
- Before launching a Supabase or multi-tenant SaaS application.
- Whenever new SQL migrations or tenant-scoped REST/API routes are added.

## Workflow
1. **Static RLS Migration Audit:**
   ```bash
   secguard tenant sql ./supabase/migrations --format table
   ```
   Flags tables missing `ENABLE ROW LEVEL SECURITY`, tables with zero `CREATE POLICY` statements, permissive `USING (true)`/`WITH CHECK (true)` on `UPDATE`/`DELETE`, and `SECURITY DEFINER` functions missing `SET search_path`.
2. **Live Cross-Tenant BOLA/IDOR Probe (Pro, localhost-locked):**
   ```bash
   secguard tenant bola --url http://localhost:3000/api/orders/{id} --id order_user_a --user-a "Bearer <tokenA>" --user-b "Bearer <tokenB>"
   ```
3. **Remediate & Re-verify:** Apply the generated RLS SQL policy patch and confirm User B receives `401`/`403`/`404` on User A's resource.
