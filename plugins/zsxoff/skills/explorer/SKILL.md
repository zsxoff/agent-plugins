---
name: explorer
description: Explore repositories, text files, and structured data. Use when exploring codebases, finding files or text, or querying JSON, YAML, TOML, or XML.
---

# explorer

Choose the right tool per task and format. Run targeted, non-interactive commands and extract relevant snippets instead of dumping whole files.

## When to use explorer

- Exploring repository layout, modules, or entry points.
- Searching text, strings, identifiers, or code patterns.
- Finding files by name, extension, or path.
- Inspecting, validating, or querying structured data (JSON, YAML, TOML, XML).
- Extracting matching snippets from large files.

## Rules

- Prefer specialized CLI tools over generic pipelines when more accurate or concise.
- Respect `.gitignore` unless ignored files are relevant.
- Scope searches to the target repo unless broader results are needed.
- Resolve uncertain paths before reading; read only relevant files and stop once evidence suffices.
- Avoid interactive tools and unbounded dumps; never modify files unless explicitly requested.

## Tool selection

- Prioritize the language's LSP server, if available, when working with source files and code (definitions, references, symbols, types).
- Use the client's built-in search/read tools for simple file lookups, text search, and line ranges when available.
- Use CLI tools for structured data queries, complex filtering or aggregation, pipelines, or custom output formats.
- Pick tools and flags that maximize precision and minimize output.

## Required tools

- `fd`
- `git`
- `jq`
- `rg` (ripgrep)
- `yq`
