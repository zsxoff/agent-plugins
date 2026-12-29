---
name: explorer
description: Explore repositories, find files or text, and query JSON, YAML, TOML, or XML.
---

# explorer

Explore code and structured data with minimal output and context cost.

## Rules

- Prefer LSP tools for definitions, references, symbols, and types when available; otherwise use `rg`.
- Use client search/read tools for simple lookups and line ranges; use `fd`/`rg`/`jq`/`yq` for file discovery, text search, and structured-data filtering or aggregation.
- Scope searches to the target repo and respect `.gitignore` unless ignored files matter. Prune `.git` and dependency dirs (`fd -E .git -E node_modules`); avoid `find /`.
- Before web sources or config research, check local source checkouts on matching tags and `command -v` for tools; skip config research for missing tools.
- Parallelize independent calls or batch them into one command: tool outputs stay in context for later turns. Never chain them with `&&` after `rg` (exit 1 on no match).
- Resolve uncertain paths first; read narrow ranges and cap output (`head`, `rg -m 20` per file, `jq` projections). Don't re-read unchanged content or re-grep known results; stop once evidence suffices.
- Use absolute paths over `cd`.
- Never modify files unless requested. Run non-interactively and avoid hangs: `GIT_TERMINAL_PROMPT=0` for git, `timeout`/`curl --max-time` for network, `>/dev/null 2>&1` on `&` jobs.
- Don't regex-parse source or config tables (macros break them); read definitions directly.
- Skip JS-rendered HTML shells after one empty response; fetch raw markdown, schemas, or source.
- After two failed API/flag guesses, run `--help` or read the implementation.

## Required tools

- `fd`
- `git`
- `jq`
- `rg` (ripgrep)
- `yq`
