---
name: vendor-coi-tracker
description: Track subcontractor COI, W-9 & GL limits with AP Payment-Hold CSV & emails.
version: "1.0.0"
---

# Vendor COI, W-9 & NDA Tracker (#98)

Local subcontractor compliance auditor for ACORD 25 COI expiry dates, GL/Workers Comp minimums, W-9/W-8BEN forms, Additional Insured endorsements, and NDAs. Flags PAYMENT_HOLD_CRITICAL vendors and generates Accounts Payable hold CSVs, polite renewal emails, and .ics reminders.

## Quick CLI Usage

```bash
npx @bizguard/vendor-coi-tracker audit ./vendors-compliance.csv
```

## MCP Server

Register `vendor-coi-tracker-mcp` in `.mcp.json` to expose: `audit_vendor_coi`.

## Licensing

- Set `COLLET_LICENSE_KEY` or run `bizguard license activate <KEY>` (stored in `~/.collet/licenses.json`).
- Full Pro features & license key -> https://collet-jade.vercel.app/products/vendor-coi-tracker
