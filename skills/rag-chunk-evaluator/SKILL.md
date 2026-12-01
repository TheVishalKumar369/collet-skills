---
name: rag-chunk-evaluator
description: Benchmark RAG chunk-size, overlap, and splitter strategies locally with deterministic BM25 Recall@K and MRR metrics.
version: "1.0.0"
---

# RAG Chunk Evaluator (#86)

## CLI Workflow
`rag-chunk-evaluator evaluate --docs ./kb --eval qa-eval.json --out ./rag-report`

## MCP Tools
- `evaluate_rag_chunks`: Runs a local BM25 sweep across `fixed-tokens`, `markdown-headings`, and `sentence-aware` splitters and declares the winning strategy.
