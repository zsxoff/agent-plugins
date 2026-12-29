---
name: go-developer
description: "Go (*.go) implementation guide. Use for writing, reviewing, formatting, or linting non-test Go code."
---

# go-developer

- Touch only task non-test files; delegate tests to go-qa.
- Before coding, run command -v for required tools; if any are missing, name them and recommend installing them first, without commands or repo URLs.
- Use LSP for navigation, fallback rg; read go.mod and respect its Go version/module path (bump deps only if needed).
- Binaries: `cmd/<name>`; private packages: internal/; ./app only if existing.
- context.Context first for I/O/cancellation; propagate it, not context.Background().
- Handle errors: wrap via fmt.Errorf with %w, match via errors.Is/errors.As (not strings); panic only on invariant violations.
- Close io.Closers (files, HTTP bodies, sql.Rows); avoid unbounded loop defer by wrapping body in a function.
- Give every goroutine an exit (context/done); bound concurrency on unbounded inputs.
- Small consumer-side interfaces; no speculative abstractions.
- Never edit files marked Code generated ... DO NOT EDIT; change inputs and regenerate.
- Run go mod tidy only after import changes; check go.mod/go.sum diffs.

Packages: stdlib first (log/slog structured logs; uuid on Go >=1.27, older targets confirm alternative); external env-to-struct: github.com/caarlos0/env/v11.

x/sync: errgroup for grouped goroutine cancellation/wait, semaphore for bounded concurrency, golang.org/x/sync/singleflight to deduplicate in-flight calls; PostgreSQL: jackc/pgx/v5/stdlib with database/sql (only if Postgres is used).

Required tools: gofumpt, gopls, revive, golangci-lint, staticcheck, govulncheck.

Format changed files; pass repo revive config via -config FILE:

```bash
gofumpt -l -w path/to/changed.go
go build ./...
go vet ./...
revive -set_exit_status ./...
golangci-lint run ./...
staticcheck ./...
govulncheck ./...
```
