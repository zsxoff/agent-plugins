---
name: go-developer
description: "Go (*.go) implementation guide. Use for writing, reviewing, formatting, or linting non-test Go code."
---

# go-developer

- Touch only task non-test files; delegate tests to go-qa.
- When asked to optimize speed, reduce RAM, profile or benchmark, load `go-performance` alongside this skill and measure before/after with benchmarks rather than applying speculative micro-optimizations.
- Before coding, run command -v for required tools; if any are missing, name them and recommend installing them first, without commands or repo URLs.
- Use LSP for navigation, fallback rg; read go.mod and respect its Go version/module path (bump deps only if needed).
- Project layout: keep all Go code under `./app` (`go.mod` at repo root); binaries: `app/cmd/<name>`; private packages: `app/internal/`.
- Use Taskfile (`task`) for build/test/lint tasks instead of a Makefile; build binaries into `.build/` and add it to `.gitignore`.
- Edit discipline: apply `edit`/`write` calls sequentially first, then run `gofumpt`/tests/linters in a separate later tool call after all writes finish. Never mix file edits with `gofumpt`/test/lint Bash calls in one parallel batch (causes truncated reads like `size of file changed during reading` and half-applied states), and avoid parallel `edit` calls on the same file (one bad block rejects the batch). Match `edit` `oldText` only from fresh `read`/CodeGraph output, never from memory.
- Keep OS-only variables, constants and helpers inside matching build-tagged files (`foo_linux.go`, `foo_windows.go`); host `go vet`/`staticcheck` flags them as unused (`U1000`) if placed in shared untagged files. For cross-platform packages cross-compile and cross-vet on target `GOOS`/`GOARCH` (`GOOS=... GOARCH=... CGO_ENABLED=0 go build`, `GOOS=... GOARCH=... go vet ./...`) — host vet misses target-only files.
- CLI entry pattern: keep `main.go` minimal — `ctx, stop := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)`, `code := cli.Run(ctx, os.Args[1:], os.Stdout, os.Stderr)`, `stop()`, `os.Exit(code)` (a `defer stop()` never runs before `os.Exit`). Parse flags on `flag.NewFlagSet(..., flag.ContinueOnError)` writing to the passed `stderr` writer; never use global `flag`, `log.Fatal` or `os.Exit` deep inside packages — `Run` returns exit codes (e.g. 0 success, 1 domain findings/failure, 2 usage/config/I/O error) so it is testable without subprocesses.
- context.Context first for I/O/cancellation; propagate it, not context.Background().
- Handle errors: wrap via fmt.Errorf with %w, match via errors.Is/errors.As (not strings); panic only on invariant violations.
- Close io.Closers (files, HTTP bodies, sql.Rows); avoid unbounded loop defer by wrapping body in a function. Check or explicitly discard (`_ = f.Close()`) error returns from `Close` and buffer `Write` calls so revive `unhandled-error` passes.
- Raw Unix `syscall` contracts: when bypassing `os` wrappers for raw `syscall` calls, handle their raw semantics explicitly — `syscall.Read` returns `n == 0, err == nil` at EOF (not `io.EOF`) and `n = -1` on error (e.g. `EISDIR`) — check `err` before accumulating `n` or slicing buffers, retry `EINTR` explicitly, and pass `O_CLOEXEC` explicitly on `syscall.Open`. Isolate raw syscalls behind small build-tagged helpers with matching types across tags (e.g. `type readHandle = int` on Unix and `*os.File` on Windows) so shared caller loops stay clean.
- Never compute OS C struct field offsets or enum numbers from memory. Read the struct definition in `GOROOT/src/syscall` or `internal/syscall/windows` and verify offsets via a mirror struct with `unsafe.Offsetof` (tested by `go-qa`), using explicit `encoding/binary` offset constants in pure `[]byte` parsers with no `unsafe` in the parser itself. Keep pure byte decoders in untagged files separate from OS-tagged syscall wrappers so they compile and fuzz on any host.
- Per-worker ownership in concurrent pools: prefer state indexed by worker ID (reusable buffers and accumulated result slices owned by worker `i` for sequential jobs including inline jobs sharing that worker ID) over shared mutable scratch protected by locks or excessive result channels, and merge worker slices after `wg.Wait()`. Keep shared matchers/lookup tables immutable after construction. Never return slices aliasing pooled or worker-reused buffers to a caller that outlives the next job — copy into exact-sized slices or transfer ownership explicitly.
- Give every goroutine an exit (context/done); bound concurrency on unbounded inputs.
- Small consumer-side interfaces; no speculative abstractions.
- Never edit files marked Code generated ... DO NOT EDIT; change inputs and regenerate.
- Run go mod tidy only after import changes; check go.mod/go.sum diffs.

Packages: stdlib first (log/slog structured logs; uuid on Go >=1.27, older targets confirm alternative); external env-to-struct: github.com/caarlos0/env/v11.

x/sync: errgroup for grouped goroutine cancellation/wait, semaphore for bounded concurrency, golang.org/x/sync/singleflight to deduplicate in-flight calls — but when dependency-free builds are requested, use stdlib `sync.WaitGroup` with bounded channels/worker pools instead of adding `x/sync`. PostgreSQL: jackc/pgx/v5/stdlib with database/sql (only if Postgres is used).

Required tools: task, gofumpt, gopls, revive, golangci-lint, staticcheck, govulncheck.

When `Taskfile.yml` defines `lint` or `check` tasks, run `task check` (or `task lint`) via the Bash tool once all file edits are complete. Use the individual commands below only when bootstrapping a new project without a Taskfile or debugging one specific tool. Keep doc comments on packages and exported symbols (package comments and exported comments satisfy default `revive` rules without extra config); pass repo revive config via `-config FILE` when the repo provides one.

```bash
gofumpt -l -w path/to/changed.go
go build ./...
go vet ./...
revive -set_exit_status ./...
golangci-lint run ./...
staticcheck ./...
govulncheck ./...
```
