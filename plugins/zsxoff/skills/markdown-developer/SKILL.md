---
name: markdown-developer
description: Markdown (*.md) style and workflow guide. Use when creating, editing, reviewing, formatting, or linting Markdown files.
---

# markdown-developer

## When to use

Only for Markdown files created or edited in the current task. Leave unrelated files unchanged even if they fail linting.

Check for configs in the file's or parent directories:

- `.markdownlint-cli2.{jsonc,yaml,cjs,mjs}` or `.markdownlint.{jsonc,json,yaml,yml,cjs,mjs}`
- `.vscode/settings.json` (`markdownlint.*` settings)

## Rules

- Keep paragraphs on one line; ignore default MD013 unless markdownlint config enables line-length checks.
- In Russian text, prefer `е` over `ё`.
- Separate logical blocks with a blank line.
- Give every fenced code block a language tag.
- Keep existing file style (ATX headings, list markers, indentation) unless config overrides.
- Lint and format with `markdownlint-cli2`, run from the config directory (or use `--config`) so config and ignores apply.
- Run `markdownlint-cli2 --fix` first, manually fix the rest, and re-lint until clean.
- Review the diff after `--fix` to avoid unrelated reformatting.
- Once config is checked, edit and lint without unnecessary pauses.

## Required tools

- `markdownlint-cli2` (install if missing: `pnpm add -g markdownlint-cli2`)

## Commands

### Linting

```bash
markdownlint-cli2 path/to/file.md                  # Lint a specific file
cd path/to/docs && markdownlint-cli2 file.md       # Lint from directory with config
markdownlint-cli2 --no-globs path/to/file.md       # Literal path with special characters (?, [)
markdownlint-cli2 .                                # Current directory Markdown files (non-recursive)
markdownlint-cli2 "**/*.md" "#node_modules"        # Recursive, ignoring node_modules
markdownlint-cli2 --config path/to/config.json path/to/file.md # Explicit config file
git diff HEAD --name-only --diff-filter=ACM -- '*.md' | xargs -r markdownlint-cli2 --no-globs # Modified tracked Markdown files
```

### Formatting

```bash
markdownlint-cli2 --fix path/to/file.md            # Auto-fix a specific file
markdownlint-cli2 --fix .                          # Auto-fix current directory (non-recursive)
markdownlint-cli2 --fix "**/*.md" "#node_modules"  # Auto-fix recursively, ignoring node_modules
markdownlint-cli2 - --format < path/to/file.md     # Fixed content to stdout (file unchanged)
```
