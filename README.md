# Collet Skills (100 AI Coding Agent Skills)

Official public `SKILL.md` repository for **[Collet](https://collet-jade.vercel.app)** — 100 local-first developer CLI tools, MCP servers, and deterministic AI coding-agent guardrails across 10 vertical suites.

## Quick Install (`skills.sh`)

Install all 100 skills at once into Claude Code, Cursor, Windsurf, Cline, or any Agent Skills-compatible client:

```bash
npx skills add TheVishalKumar369/collet-skills
```

Or install a single skill by slug:

```bash
npx skills add TheVishalKumar369/collet-skills --skill mcp-doctor
```

Browse interactive docs, `.mcp.json` snippets, cross-category bundles, and Pro licenses at **[https://collet-jade.vercel.app](https://collet-jade.vercel.app)**.

---

## Skill Catalog by Suite

### AgentGuard Suite (10 skills)

> 10 CLI & MCP guardrails for Claude Code, Cursor, secrets, worktrees, and token budgets. — [View Suite on Collet](https://collet-jade.vercel.app/suites/agentguard-suite)

| # | Skill | Description | Links |
| :---: | --- | --- | --- |
| 1 | [`mcp-doctor`](./skills/mcp-doctor/SKILL.md) | Audit MCP configs, startup token burn, tool hints, and 2026-07-28 HTTP compliance. | [Collet Page](https://collet-jade.vercel.app/products/mcp-doctor) |
| 2 | [`zero-secret`](./skills/zero-secret/SKILL.md) | AES-256-GCM secret vault & response scrubber so AI agents never see raw API keys. | [Collet Page](https://collet-jade.vercel.app/products/zero-secret) |
| 3 | [`skill-guard`](./skills/skill-guard/SKILL.md) | Static security scanner for SKILL.md, CLAUDE.md, and scripts with SARIF v2.1.0. | [Collet Page](https://collet-jade.vercel.app/products/skill-guard) |
| 4 | [`rule-enforcer`](./skills/rule-enforcer/SKILL.md) | Enforce CLAUDE.md rules deterministically via PreToolUse & Cursor hooks in <50ms. | [Collet Page](https://collet-jade.vercel.app/products/rule-enforcer) |
| 5 | [`claude-wait-notifier`](./skills/claude-wait-notifier/SKILL.md) | Instant desktop & mobile alerts when Claude Code waits for permission or finishes. | [Collet Page](https://collet-jade.vercel.app/products/claude-wait-notifier) |
| 6 | [`context-slim`](./skills/context-slim/SKILL.md) | 3-tool MCP stdio proxy that cuts initial schema context-window burn by 60-80%. | [Collet Page](https://collet-jade.vercel.app/products/context-slim) |
| 7 | [`worktree-guard`](./skills/worktree-guard/SKILL.md) | Detect file overlaps, lockfile collisions, and merge-tree conflicts across worktrees. | [Collet Page](https://collet-jade.vercel.app/products/worktree-guard) |
| 8 | [`vibediff-gate`](./skills/vibediff-gate/SKILL.md) | Catch slopsquatted packages, empty catch blocks, and zero-test AI PRs before merge. | [Collet Page](https://collet-jade.vercel.app/products/vibediff-gate) |
| 9 | [`docsync-catcher`](./skills/docsync-catcher/SKILL.md) | Catch stale AGENTS.md, README.md, SKILL.md, and OpenAPI drift after AI sprints. | [Collet Page](https://collet-jade.vercel.app/products/docsync-catcher) |
| 10 | [`token-budget`](./skills/token-budget/SKILL.md) | Enforce CI/CD context token budgets on CLAUDE.md, AGENTS.md, skills, and .mcp.json. | [Collet Page](https://collet-jade.vercel.app/products/token-budget) |

### SecGuard Suite (10 skills)

> 10 local-first AppSec & EU compliance CLI/MCP tools for modern SaaS teams. — [View Suite on Collet](https://collet-jade.vercel.app/suites/secguard-suite)

| # | Skill | Description | Links |
| :---: | --- | --- | --- |
| 11 | [`tenant-guard`](./skills/tenant-guard/SKILL.md) | Catch Supabase RLS gaps & Cross-Tenant BOLA/IDOR leaks before launch. | [Collet Page](https://collet-jade.vercel.app/products/tenant-guard) |
| 12 | [`cra-guard`](./skills/cra-guard/SKILL.md) | EU Cyber Resilience Act SBOMs, OSV.dev CVEs & ENISA incident kit. | [Collet Page](https://collet-jade.vercel.app/products/cra-guard) |
| 13 | [`webhook-spoof`](./skills/webhook-spoof/SKILL.md) | Prove Stripe, Dodo, Shopify & GitHub webhooks reject forged replays. | [Collet Page](https://collet-jade.vercel.app/products/webhook-spoof) |
| 14 | [`ratelimit-prober`](./skills/ratelimit-prober/SKILL.md) | Verify auth, AI & checkout routes enforce HTTP 429 and 413 caps. | [Collet Page](https://collet-jade.vercel.app/products/ratelimit-prober) |
| 15 | [`header-fixer`](./skills/header-fixer/SKILL.md) | Audit live CSP, HSTS & CORS headers and generate framework patches. | [Collet Page](https://collet-jade.vercel.app/products/header-fixer) |
| 16 | [`bundle-secret-watcher`](./skills/bundle-secret-watcher/SKILL.md) | Catch API keys leaked in .next/dist bundles and NEXT_PUBLIC_ vars. | [Collet Page](https://collet-jade.vercel.app/products/bundle-secret-watcher) |
| 17 | [`jwt-session-auditor`](./skills/jwt-session-auditor/SKILL.md) | Audit JWT weak secrets, auth cookie flags & post-logout revocation. | [Collet Page](https://collet-jade.vercel.app/products/jwt-session-auditor) |
| 18 | [`ssrf-redirect-prober`](./skills/ssrf-redirect-prober/SKILL.md) | Prove SSRF with a safe local canary server and catch Open Redirects. | [Collet Page](https://collet-jade.vercel.app/products/ssrf-redirect-prober) |
| 19 | [`sqli-ast-scanner`](./skills/sqli-ast-scanner/SKILL.md) | AST-based raw SQLi scanner for Prisma, Drizzle, Knex, TypeORM & Python. | [Collet Page](https://collet-jade.vercel.app/products/sqli-ast-scanner) |
| 20 | [`ai-act-register`](./skills/ai-act-register/SKILL.md) | Generate an EU AI Act Art. 50 & PII transparency register from code. | [Collet Page](https://collet-jade.vercel.app/products/ai-act-register) |

### WebQA Suite (10 skills)

> 10 live-DOM Playwright, WCAG 2.2, WebMCP, CWV, SEO & AEO QA tools in one CLI. — [View Suite on Collet](https://collet-jade.vercel.app/suites/webqa-suite)

| # | Skill | Description | Links |
| :---: | --- | --- | --- |
| 21 | [`accessfix`](./skills/accessfix/SKILL.md) | Live-DOM WCAG 2.2 AA & keyboard flow auditor mapped directly to source lines. | [Collet Page](https://collet-jade.vercel.app/products/accessfix) |
| 22 | [`webmcp-ready`](./skills/webmcp-ready/SKILL.md) | Audit WebMCP forms, navigator.modelContext, llms.txt & AI search bot rules. | [Collet Page](https://collet-jade.vercel.app/products/webmcp-ready) |
| 23 | [`cwv-profiler`](./skills/cwv-profiler/SKILL.md) | Pinpoint exact DOM elements & JS long tasks hurting LCP, CLS, and INP. | [Collet Page](https://collet-jade.vercel.app/products/cwv-profiler) |
| 24 | [`flake-killer`](./skills/flake-killer/SKILL.md) | Diagnose Playwright trace .zip failures & rewrite brittle E2E selectors. | [Collet Page](https://collet-jade.vercel.app/products/flake-killer) |
| 25 | [`link-og-crawler`](./skills/link-og-crawler/SKILL.md) | Pre-launch crawler catching 404s, redirect chains, canonicals & broken OG cards. | [Collet Page](https://collet-jade.vercel.app/products/link-og-crawler) |
| 26 | [`rtl-i18n-auditor`](./skills/rtl-i18n-auditor/SKILL.md) | Catch +35% pseudo-localization clipping, Arabic RTL overflow & i18n JSON drift. | [Collet Page](https://collet-jade.vercel.app/products/rtl-i18n-auditor) |
| 27 | [`email-html-checker`](./skills/email-html-checker/SKILL.md) | Pre-flight HTML email auditor for Gmail 102KB clipping, Outlook CSS & dark mode. | [Collet Page](https://collet-jade.vercel.app/products/email-html-checker) |
| 28 | [`token-drift-detector`](./skills/token-drift-detector/SKILL.md) | Catch rogue hex colors, stray radii & font drift against your design tokens. | [Collet Page](https://collet-jade.vercel.app/products/token-drift-detector) |
| 29 | [`bundle-diet`](./skills/bundle-diet/SKILL.md) | Trim bloated Next.js & Vite gzipped chunks, heavy imports & font weights. | [Collet Page](https://collet-jade.vercel.app/products/bundle-diet) |
| 30 | [`aeo-citation-tracker`](./skills/aeo-citation-tracker/SKILL.md) | Audit SSR vs CSR AI-crawler visibility, JSON-LD entities & answer readiness. | [Collet Page](https://collet-jade.vercel.app/products/aeo-citation-tracker) |

### ShopGuard Suite (10 skills)

> 10 Shopify Plus & Merchant Ops CLI/MCP tools for fraud, feeds, Liquid, coupons & VAT. — [View Suite on Collet](https://collet-jade.vercel.app/suites/shopguard-suite)

| # | Skill | Description | Links |
| :---: | --- | --- | --- |
| 31 | [`fraud-order-scorer`](./skills/fraud-order-scorer/SKILL.md) | Score risky Shopify orders across 12 fraud signals and draft ID verification emails. | [Collet Page](https://collet-jade.vercel.app/products/fraud-order-scorer) |
| 32 | [`mixed-cart-guard`](./skills/mixed-cart-guard/SKILL.md) | Enforce min-order & lead-time rules on special SKUs and scaffold Shopify Functions. | [Collet Page](https://collet-jade.vercel.app/products/mixed-cart-guard) |
| 33 | [`bundle-3pl-exploder`](./skills/bundle-3pl-exploder/SKILL.md) | Explode virtual Shopify bundles into 3PL component SKUs with penny-exact proration. | [Collet Page](https://collet-jade.vercel.app/products/bundle-3pl-exploder) |
| 34 | [`collection-menu-guard`](./skills/collection-menu-guard/SKILL.md) | Snapshot Shopify collections, menus & redirects and generate GraphQL restore plans. | [Collet Page](https://collet-jade.vercel.app/products/collection-menu-guard) |
| 35 | [`shopfunc-migrator`](./skills/shopfunc-migrator/SKILL.md) | Migrate legacy Ruby Shopify Scripts to TypeScript Shopify Functions with tests. | [Collet Page](https://collet-jade.vercel.app/products/shopfunc-migrator) |
| 36 | [`orphan-liquid-cleaner`](./skills/orphan-liquid-cleaner/SKILL.md) | Detect uninstalled-app Liquid scripts, orphan snippets & stale settings_data bloat. | [Collet Page](https://collet-jade.vercel.app/products/orphan-liquid-cleaner) |
| 37 | [`coupon-stack-guard`](./skills/coupon-stack-guard/SKILL.md) | Simulate combinatorial Shopify promo & B2B stacking to stop negative-profit leaks. | [Collet Page](https://collet-jade.vercel.app/products/coupon-stack-guard) |
| 38 | [`shopping-feed-validator`](./skills/shopping-feed-validator/SKILL.md) | Validate Google, Meta & ChatGPT product feeds with Mod-10 GTIN math before upload. | [Collet Page](https://collet-jade.vercel.app/products/shopping-feed-validator) |
| 39 | [`return-reason-miner`](./skills/return-reason-miner/SKILL.md) | Cluster SKU return reasons, compute True Net Return Cost & generate PDP fix advice. | [Collet Page](https://collet-jade.vercel.app/products/return-reason-miner) |
| 40 | [`currency-vat-checker`](./skills/currency-vat-checker/SKILL.md) | Catch EU/UK VAT margin erosion, ugly FX decimals & >12% Shopify Markets arbitrage. | [Collet Page](https://collet-jade.vercel.app/products/currency-vat-checker) |

### CMSGuard Suite (10 skills)

> 10 WordPress, CMS & agency web-ops CLI/MCP tools for speed, PHP 8.4, migrations & handoffs. — [View Suite on Collet](https://collet-jade.vercel.app/suites/cmsguard-suite)

| # | Skill | Description | Links |
| :---: | --- | --- | --- |
| 41 | [`site-to-elementor`](./skills/site-to-elementor/SKILL.md) | Convert semantic HTML/CSS layouts into valid Elementor Flexbox Container JSON templates. | [Collet Page](https://collet-jade.vercel.app/products/site-to-elementor) |
| 42 | [`wp-speed-fixer`](./skills/wp-speed-fixer/SKILL.md) | Audit wp_options autoload bloat, plugin assets & cache headers with copy-paste patches. | [Collet Page](https://collet-jade.vercel.app/products/wp-speed-fixer) |
| 43 | [`wp-php84-auditor`](./skills/wp-php84-auditor/SKILL.md) | Catch PHP 8.2–8.4 deprecations, legacy WP APIs & cross-plugin global function collisions. | [Collet Page](https://collet-jade.vercel.app/products/wp-php84-auditor) |
| 44 | [`wp-i18n-guard`](./skills/wp-i18n-guard/SKILL.md) | Prevent PHP 8+ printf crashes in WordPress .po/.pot files & enforce brand glossaries. | [Collet Page](https://collet-jade.vercel.app/products/wp-i18n-guard) |
| 45 | [`wp-surface-scanner`](./skills/wp-surface-scanner/SKILL.md) | Read-only WordPress external surface & wp-config.php security hygiene scanner. | [Collet Page](https://collet-jade.vercel.app/products/wp-surface-scanner) |
| 46 | [`webflow-to-nextjs`](./skills/webflow-to-nextjs/SKILL.md) | Migrate exported Webflow HTML/CSS sites into clean Next.js App Router + Tailwind code. | [Collet Page](https://collet-jade.vercel.app/products/webflow-to-nextjs) |
| 47 | [`newsletter-link-guard`](./skills/newsletter-link-guard/SKILL.md) | Pre-send QA gate for Ghost, Substack & Beehiiv newsletters: links, UTMs & 102KB clip. | [Collet Page](https://collet-jade.vercel.app/products/newsletter-link-guard) |
| 48 | [`cloudflare-rule-optimizer`](./skills/cloudflare-rule-optimizer/SKILL.md) | Audit Cloudflare DNS origin IP leaks, static cache misses, redirect chains & SPF/DMARC. | [Collet Page](https://collet-jade.vercel.app/products/cloudflare-rule-optimizer) |
| 49 | [`agency-handoff-auditor`](./skills/agency-handoff-auditor/SKILL.md) | Pre-launch & client handoff auditor catching Disallow:/, noindex, Lorem ipsum & DNS. | [Collet Page](https://collet-jade.vercel.app/products/agency-handoff-auditor) |
| 50 | [`staging-db-scrubber`](./skills/staging-db-scrubber/SKILL.md) | Scrub prod SQL dumps for staging with UTF-8 PHP-serialized URL replace & PII masking. | [Collet Page](https://collet-jade.vercel.app/products/staging-db-scrubber) |

### OpsGuard Suite (10 skills)

> 10 read-only DevOps, Cloud FinOps, K8s & Postgres reliability CLIs and MCP servers. — [View Suite on Collet](https://collet-jade.vercel.app/suites/opsguard-suite)

| # | Skill | Description | Links |
| :---: | --- | --- | --- |
| 51 | [`k8s-crashdoctor`](./skills/k8s-crashdoctor/SKILL.md) | Diagnose K8s CrashLoopBackOff, OOMKilled 137 & probe loops with merge-patch YAML. | [Collet Page](https://collet-jade.vercel.app/products/k8s-crashdoctor) |
| 52 | [`cloudwaste-finops`](./skills/cloudwaste-finops/SKILL.md) | Find idle AWS/GCP/DO EBS, NAT Gateways & EIPs with exact monthly USD savings. | [Collet Page](https://collet-jade.vercel.app/products/cloudwaste-finops) |
| 53 | [`tf-destroy-gate`](./skills/tf-destroy-gate/SKILL.md) | Block accidental RDS/S3 destruction and 0.0.0.0/0 DB ports in terraform plan JSON. | [Collet Page](https://collet-jade.vercel.app/products/tf-destroy-gate) |
| 54 | [`docker-slim-hardener`](./skills/docker-slim-hardener/SKILL.md) | Fix root Dockerfiles, cache-busting COPY . . & bloat with multi-stage diffs. | [Collet Page](https://collet-jade.vercel.app/products/docker-slim-hardener) |
| 55 | [`pg-explain-advisor`](./skills/pg-explain-advisor/SKILL.md) | Turn Postgres EXPLAIN JSON & ORM N+1 logs into CREATE INDEX CONCURRENTLY DDL. | [Collet Page](https://collet-jade.vercel.app/products/pg-explain-advisor) |
| 56 | [`zero-downtime-migration`](./skills/zero-downtime-migration/SKILL.md) | Catch table-locking Postgres migrations before deploy with Expand-and-Contract SQL. | [Collet Page](https://collet-jade.vercel.app/products/zero-downtime-migration) |
| 57 | [`queue-dlq-triager`](./skills/queue-dlq-triager/SKILL.md) | Cluster thousands of BullMQ/SQS DLQ failures and emit safe rate-limited replays. | [Collet Page](https://collet-jade.vercel.app/products/queue-dlq-triager) |
| 58 | [`email-dns-prober`](./skills/email-dns-prober/SKILL.md) | Audit SPF 10-lookup PermError, DKIM, DMARC, CAA & TLS expiry with DNS TXT fixes. | [Collet Page](https://collet-jade.vercel.app/products/email-dns-prober) |
| 59 | [`selfhost-stack-deployer`](./skills/selfhost-stack-deployer/SKILL.md) | Scaffold hardened VPS Docker Compose + Caddy HTTPS + R2 backups & audit compose. | [Collet Page](https://collet-jade.vercel.app/products/selfhost-stack-deployer) |
| 60 | [`gha-speed-optimizer`](./skills/gha-speed-optimizer/SKILL.md) | Cut GitHub Actions minutes and block PR script-injection vulnerabilities in YAML. | [Collet Page](https://collet-jade.vercel.app/products/gha-speed-optimizer) |

### FinGuard Suite (10 skills)

> 10 local, integer-cents CLI & MCP tools for SaaS billing, accounting, and FinOps. — [View Suite on Collet](https://collet-jade.vercel.app/suites/finguard-suite)

| # | Skill | Description | Links |
| :---: | --- | --- | --- |
| 61 | [`meterguard-auditor`](./skills/meterguard-auditor/SKILL.md) | Catch metered AI & SaaS double-billing, retry duplicates, and runaway spikes locally. | [Collet Page](https://collet-jade.vercel.app/products/meterguard-auditor) |
| 62 | [`billing-db-reconciler`](./skills/billing-db-reconciler/SKILL.md) | Catch Zombie-Pro MRR leaks and Paid-but-Locked users between Stripe/Dodo and App DB. | [Collet Page](https://collet-jade.vercel.app/products/billing-db-reconciler) |
| 63 | [`intercompany-elim-checker`](./skills/intercompany-elim-checker/SKILL.md) | Match multi-entity intercompany ledgers and build penny-balanced elimination CSVs. | [Collet Page](https://collet-jade.vercel.app/products/intercompany-elim-checker) |
| 64 | [`client-doc-chase`](./skills/client-doc-chase/SKILL.md) | Track missing monthly accounting client docs with Email/WhatsApp drafts & HTML UI. | [Collet Page](https://collet-jade.vercel.app/products/client-doc-chase) |
| 65 | [`late-invoice-chaser`](./skills/late-invoice-chaser/SKILL.md) | Integer-cents AR aging, chronic late-payer scoring, and Stage 1-3 follow-up drafts. | [Collet Page](https://collet-jade.vercel.app/products/late-invoice-chaser) |
| 66 | [`churn-risk-triager`](./skills/churn-risk-triager/SKILL.md) | Merge billing dunning, usage drop-offs, and support tickets into an MRR save-list. | [Collet Page](https://collet-jade.vercel.app/products/churn-risk-triager) |
| 67 | [`receipt-tax-csv`](./skills/receipt-tax-csv/SKILL.md) | Extract local TXT, HTML, EML, JSON & PDF receipts into a multi-currency Tax CSV. | [Collet Page](https://collet-jade.vercel.app/products/receipt-tax-csv) |
| 68 | [`saas-spend-finder`](./skills/saas-spend-finder/SKILL.md) | Find recurring SaaS spend, stealth >8% price hikes, and overlapping tools from CSVs. | [Collet Page](https://collet-jade.vercel.app/products/saas-spend-finder) |
| 69 | [`ppp-price-simulator`](./skills/ppp-price-simulator/SKILL.md) | Model COGS-protected regional PPP pricing tiers across 55+ countries for Dodo/Stripe. | [Collet Page](https://collet-jade.vercel.app/products/ppp-price-simulator) |
| 70 | [`freelancer-tax-runway`](./skills/freelancer-tax-runway/SKILL.md) | Local irregular-income tax vault, -10% FX shock stress test, and cash runway engine. | [Collet Page](https://collet-jade.vercel.app/products/freelancer-tax-runway) |

### MobGuard Suite (10 skills)

> 10-in-1 Mobile QA, Compliance & Store-Readiness Suite for iOS, Android, RN & Flutter — [View Suite on Collet](https://collet-jade.vercel.app/suites/mobguard-suite)

| # | Skill | Description | Links |
| :---: | --- | --- | --- |
| 71 | [`storesafety-privacy`](./skills/storesafety-privacy/SKILL.md) | Audit Apple PrivacyInfo.xcprivacy & Play Data Safety SDK drift with XML/CSV patches | [Collet Page](https://collet-jade.vercel.app/products/storesafety-privacy) |
| 72 | [`native-build-doctor`](./skills/native-build-doctor/SKILL.md) | Diagnose Expo, RN, Gradle/AGP, CocoaPods & Flutter build and SDK version conflicts | [Collet Page](https://collet-jade.vercel.app/products/native-build-doctor) |
| 73 | [`deeplink-verifier`](./skills/deeplink-verifier/SKILL.md) | Verify iOS AASA Universal Links & Android assetlinks.json against native configs | [Collet Page](https://collet-jade.vercel.app/products/deeplink-verifier) |
| 74 | [`aso-metadata-packager`](./skills/aso-metadata-packager/SKILL.md) | Enforce App Store & Play Store metadata limits, cut keyword waste & frame PNG cards | [Collet Page](https://collet-jade.vercel.app/products/aso-metadata-packager) |
| 75 | [`offline-sync-tester`](./skills/offline-sync-tester/SKILL.md) | Audit offline-first RN/Flutter queues & simulate airplane-mode + 503 retry chaos | [Collet Page](https://collet-jade.vercel.app/products/offline-sync-tester) |
| 76 | [`push-payload-debugger`](./skills/push-payload-debugger/SKILL.md) | Catch APNs 4KB byte overflows, silent push header conflicts & FCM v1 data bugs | [Collet Page](https://collet-jade.vercel.app/products/push-payload-debugger) |
| 77 | [`iap-restore-auditor`](./skills/iap-restore-auditor/SKILL.md) | Catch Apple 3.1.1/3.1.2 IAP & Paywall rejection bugs and Play Billing refund traps | [Collet Page](https://collet-jade.vercel.app/products/iap-restore-auditor) |
| 78 | [`mobile-size-trimmer`](./skills/mobile-size-trimmer/SKILL.md) | Inspect .apk/.aab/.ipa ZIP archives & cut asset, Lottie, R8, Hermes & JS bloat | [Collet Page](https://collet-jade.vercel.app/products/mobile-size-trimmer) |
| 79 | [`rejection-appeal-kit`](./skills/rejection-appeal-kit/SKILL.md) | Cross-check Apple/Play rejection codes locally & draft Reviewer Appeal Notes | [Collet Page](https://collet-jade.vercel.app/products/rejection-appeal-kit) |
| 80 | [`mobile-a11y-linter`](./skills/mobile-a11y-linter/SKILL.md) | Automated VoiceOver, Dynamic Type & tap-target linter for React Native & Flutter | [Collet Page](https://collet-jade.vercel.app/products/mobile-a11y-linter) |

### CreateGuard Suite (10 skills)

> 10 local-first CLI & MCP tools for video Shorts, demos, OBS, RAG, PII & SQL BI. — [View Suite on Collet](https://collet-jade.vercel.app/suites/createguard-suite)

| # | Skill | Description | Links |
| :---: | --- | --- | --- |
| 81 | [`pulsecut-engine`](./skills/pulsecut-engine/SKILL.md) | Turn any article URL or script into 1080x1920 Shorts locally with FFmpeg. | [Collet Page](https://collet-jade.vercel.app/products/pulsecut-engine) |
| 82 | [`podcast-repurposer`](./skills/podcast-repurposer/SKILL.md) | Cut 5 viral hook clips, chapters, newsletter & carousels from local podcasts. | [Collet Page](https://collet-jade.vercel.app/products/podcast-repurposer) |
| 83 | [`doc-demo-recorder`](./skills/doc-demo-recorder/SKILL.md) | Record cursor-highlighted 1080p SaaS demos from declarative YAML scripts. | [Collet Page](https://collet-jade.vercel.app/products/doc-demo-recorder) |
| 84 | [`batch-social-cropper`](./skills/batch-social-cropper/SKILL.md) | Batch-crop 16:9 videos to 9:16, 1:1 & 4:5 with -14 LUFS loudness normalization. | [Collet Page](https://collet-jade.vercel.app/products/batch-social-cropper) |
| 85 | [`obs-widget-builder`](./skills/obs-widget-builder/SKILL.md) | Export zero-server animated neon OBS Browser Source HTML/CSS/JS overlays. | [Collet Page](https://collet-jade.vercel.app/products/obs-widget-builder) |
| 86 | [`rag-chunk-evaluator`](./skills/rag-chunk-evaluator/SKILL.md) | Benchmark RAG chunk sizes & overlaps locally with BM25 Recall@K and MRR. | [Collet Page](https://collet-jade.vercel.app/products/rag-chunk-evaluator) |
| 87 | [`pii-scrubber`](./skills/pii-scrubber/SKILL.md) | Scrub logs, CSVs & SQL dumps locally with Luhn card validation & pseudonyms. | [Collet Page](https://collet-jade.vercel.app/products/pii-scrubber) |
| 88 | [`analytics-taxonomy-linter`](./skills/analytics-taxonomy-linter/SKILL.md) | AST-lint PostHog/Mixpanel/Segment/GA4 events & generate a typed tracking SDK. | [Collet Page](https://collet-jade.vercel.app/products/analytics-taxonomy-linter) |
| 89 | [`scraper-selector-monitor`](./skills/scraper-selector-monitor/SKILL.md) | Catch broken web-scraper CSS selectors & propose stable fallback selectors. | [Collet Page](https://collet-jade.vercel.app/products/scraper-selector-monitor) |
| 90 | [`duckdb-local-bi`](./skills/duckdb-local-bi/SKILL.md) | Profile local CSV/JSONL/Parquet, run read-only SQL & export SVG BI charts. | [Collet Page](https://collet-jade.vercel.app/products/duckdb-local-bi) |

### BizGuard Suite (10 skills)

> 10 local-first B2B vertical CLIs, MCP servers & white-label Shadow-DOM widgets. — [View Suite on Collet](https://collet-jade.vercel.app/suites/bizguard-suite)

| # | Skill | Description | Links |
| :---: | --- | --- | --- |
| 91 | [`specpulse-widget`](./skills/specpulse-widget/SKILL.md) | White-label 2027 AAA PC readiness & bottleneck Shadow-DOM widget + WP .zip. | [Collet Page](https://collet-jade.vercel.app/products/specpulse-widget) |
| 92 | [`contract-renewal-vault`](./skills/contract-renewal-vault/SKILL.md) | Extract vendor auto-renewal notice windows locally & export .ics alarm vaults. | [Collet Page](https://collet-jade.vercel.app/products/contract-renewal-vault) |
| 93 | [`nda-msa-redliner`](./skills/nda-msa-redliner/SKILL.md) | 100% local NDA/MSA red-flag scanner with 12 traps & counter-clause redlines. | [Collet Page](https://collet-jade.vercel.app/products/nda-msa-redliner) |
| 94 | [`fleet-maintenance-tracker`](./skills/fleet-maintenance-tracker/SKILL.md) | Small-fleet mileage/date service scheduler, lemon detector & HTML dashboard. | [Collet Page](https://collet-jade.vercel.app/products/fleet-maintenance-tracker) |
| 95 | [`construction-rfp-scorer`](./skills/construction-rfp-scorer/SKILL.md) | Triage tender bonding, liquidated damages & pay-if-paid into Bid/No-Bid scores. | [Collet Page](https://collet-jade.vercel.app/products/construction-rfp-scorer) |
| 96 | [`trade-quote-helper`](./skills/trade-quote-helper/SKILL.md) | Penny-exact job-site client quote HTML (zero COGS leak) + private margin sheet. | [Collet Page](https://collet-jade.vercel.app/products/trade-quote-helper) |
| 97 | [`clinic-noshow-review`](./skills/clinic-noshow-review/SKILL.md) | Privacy-safe clinic no-show risk queue & PHI-guarded Google review responder. | [Collet Page](https://collet-jade.vercel.app/products/clinic-noshow-review) |
| 98 | [`vendor-coi-tracker`](./skills/vendor-coi-tracker/SKILL.md) | Track subcontractor COI, W-9 & GL limits with AP Payment-Hold CSV & emails. | [Collet Page](https://collet-jade.vercel.app/products/vendor-coi-tracker) |
| 99 | [`ats-resume-verifier`](./skills/ats-resume-verifier/SKILL.md) | Real .docx/.pdf linearized ATS extractor, layout trap audit & JD keyword gap. | [Collet Page](https://collet-jade.vercel.app/products/ats-resume-verifier) |
| 100 | [`realestate-yield-widget`](./skills/realestate-yield-widget/SKILL.md) | White-label Mortgage, Cap Rate, Cashflow & DSCR Shadow-DOM widget + WP .zip. | [Collet Page](https://collet-jade.vercel.app/products/realestate-yield-widget) |

---

Built by [Collet](https://collet-jade.vercel.app). All skills in this repository contain public Markdown instructions (`SKILL.md`) and reference docs only.
