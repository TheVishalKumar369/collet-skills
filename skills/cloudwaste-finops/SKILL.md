---
name: cloudwaste-finops
description: Audit AWS, GCP, and DigitalOcean cloud inventory exports (or native AWS describe-* JSON) to identify unattached EBS/disks, unassociated EIPs, idle NAT Gateways, stale snapshots, gp2->gp3 migrations, and over-provisioned compute with real USD monthly/annual savings.
version: "1.0.0"
---

# CloudWaste FinOps Workflow

1. Export read-only inventory JSON/CSV (e.g., `aws ec2 describe-volumes`, `describe-addresses`, `describe-nat-gateways`, `describe-snapshots`, `rds describe-db-instances`).
2. Run `cloudwaste-finops <file>` or invoke `analyze_cloud_waste` MCP tool.
3. Review the ranked Top Dollar Leaks table and dry-run cleanup commands before any manual cloud action.
