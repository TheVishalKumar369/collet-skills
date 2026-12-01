---
name: email-dns-prober
description: Probe domains for MX, recursive RFC 7208 SPF (10-lookup PermError limit), DKIM selectors, DMARC policy & rua, CAA, and TLS certificate expiry (<21 days), generating exact copy-paste DNS TXT records.
version: "1.0.0"
---

# Email DNS Prober Workflow

1. Run `email-dns-prober example.com --selectors google,resend --check-tls` or invoke `probe_email_dns` MCP tool.
2. Apply the generated copy-paste DNS TXT records at your DNS provider to prevent transactional emails from landing in spam.
