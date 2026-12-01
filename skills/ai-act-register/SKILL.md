---
version: "1.0.0"
name: ai-act-register
description: Scan a codebase for AI SDK imports, model names, and surrounding PII indicators to generate an EU AI Act Art. 50 / Agency Client AI Transparency Register in Markdown, JSON, and CSV.
---

# AI Act Register (#20) — Agent Workflow

## When to Use
- Producing an EU AI Act Transparency Register or agency client AI disclosure appendix from a repository using OpenAI, Anthropic, Google Gemini, Vercel AI SDK, LangChain, Groq, Mistral, Cohere, or Ollama.

## Workflow
1. **Generate AI System Inventory & Transparency Register:**
   ```bash
   secguard aiact . --format markdown --out-md AI-TRANSPARENCY-REGISTER.md --out-csv ai-register.csv
   ```
2. **Remediate:** Add PII redaction before sending sensitive fields (`email`, `ssn`, `medical`, `salary`, etc.) to external LLM providers and include user-facing AI disclosure notices.
