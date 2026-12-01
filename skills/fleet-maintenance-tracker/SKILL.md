---
name: fleet-maintenance-tracker
description: Small-fleet mileage/date service scheduler, lemon detector & HTML dashboard.
version: "1.0.0"
---

# Fleet Maintenance Tracker (#94)

Dual mileage + calendar maintenance tracker for commercial vans and service trucks. Flags OVERDUE and DUE_SOON oil/tire/brake schedules plus registration, insurance, and DOT expiries, calculates cost-per-mile to flag high-cost lemon vehicles, and exports HTML dashboards & .ics alarms.

## Quick CLI Usage

```bash
npx @bizguard/fleet-maintenance-tracker audit --vehicles vehicles.csv --logs service-logs.csv
```

## MCP Server

Register `fleet-maintenance-tracker-mcp` in `.mcp.json` to expose: `audit_fleet_maintenance`.

## Licensing

- Set `COLLET_LICENSE_KEY` or run `bizguard license activate <KEY>` (stored in `~/.collet/licenses.json`).
- Full Pro features & license key -> https://collet-jade.vercel.app/products/fleet-maintenance-tracker
