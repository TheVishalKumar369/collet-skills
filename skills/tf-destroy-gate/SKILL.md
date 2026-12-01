---
name: tf-destroy-gate
description: Inspect Terraform/OpenTofu 'terraform show -json plan.out' for stateful resource destruction/replacement, public storage exposure, open 0.0.0.0/0 sensitive ports (22/3389/5432/3306/6379/27017), and unencrypted storage before apply.
version: "1.0.0"
---

# Terraform Destroy Gate Workflow

1. Generate a plan JSON read-only: `terraform plan -out=tfplan && terraform show -json tfplan > tfplan.json`.
2. Run `tf-destroy-gate tfplan.json --fail-on critical` or invoke `audit_terraform_plan` MCP tool.
3. Never run `terraform apply` automatically; present findings and remediation to the engineer.
