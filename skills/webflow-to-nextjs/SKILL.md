---
name: webflow-to-nextjs
description: Migrate exported Webflow static HTML/CSS/images folders into clean Next.js App Router + Tailwind CSS codebases with stripped Webflow bloat and extracted Navbar/Footer components.
version: "1.0.0"
---

# webflow-to-nextjs (#46)

## Workflow

1. Run `webflow-to-nextjs --input ./webflow-export --output ./next-app` (or MCP tool `migrate_webflow_to_nextjs`).
2. Review extracted `components/Navbar.tsx`, `components/Footer.tsx`, `app/**/page.tsx`, and `app/webflow-overrides.css`.
3. Install dependencies in `./next-app` and run `npm run build` to verify routes.
