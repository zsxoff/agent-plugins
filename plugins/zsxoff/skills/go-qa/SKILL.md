---
name: go-qa
description: "Go testing guide. Use for writing, editing, or reviewing *_test.go files, running tests, race checks, or coverage."
---

# go-qa

- Touch only task tests; read go.mod and nearby tests to match module Go version and conventions.
- Test behavior affected by change (happy, boundary, error cases), not implementation details.
- Table-driven t.Run subtests for shared cases; t.Helper() in helpers.
- Use stdlib testing (t.TempDir, t.Setenv, t.Cleanup, net/http/httptest); external assert/mock libs only if already in go.mod.
- Use t.Context() (Go >=1.24) instead of context.Background() for contexts inside tests so work is cancelled on test cleanup.
- Prefer small fakes and consumer interfaces over mock frameworks.
- Hermetic tests: no external services, fixed ports, or wall clock; use 127.0.0.1:0 and injected clocks.
- Assert errors via errors.Is/errors.As (not strings); show got/want with slices.Equal, maps.Equal, or reflect.DeepEqual.
- Avoid time.Sleep: use synchronization, testing/synctest (synctest.Test, Go >=1.25), or bounded polling with a deadline.
- Use t.Parallel only without shared state, t.Setenv, or other global changes.
- Concurrent test state: when callbacks or spawned goroutines run concurrently, guard counters/slices with atomic or sync.Mutex. Never call t.Fatal/b.Fatal from spawned goroutines or concurrent benchmark callbacks — use t.Errorf or collect errors into a slice/channel and assert after wg.Wait() on the test goroutine.
- Cross-OS portability of tests: build expected paths with filepath.Join/filepath.FromSlash or normalize with filepath.ToSlash before comparing; keep expectations consistent on Abs/Clean normalization; use t.Skipf specifically when os.Symlink fails due to OS privilege restrictions (e.g. ERROR_PRIVILEGE_NOT_HELD on Windows) — an environment skip, not a flaky-test skip.
- Use -race on concurrency (goroutines/channels/sync) changes and narrow flake repros (-count=20); fix causes, never blindly retry, sleep, skip, or weaken assertions.
- Equivalence tests on refactors/parallelization: when replacing or parallelizing logic, compare the new implementation's result set against a simple serial/reference implementation over a matrix of argument combinations, boundary exclusions and worker counts (1, 2, 4, 8), run with -race and -count=10..20. Dedup and non-determinism bugs often surface only under mixed/overlapping inputs.
- Add FuzzXxx(f *testing.F) fuzz targets for parsers, decoders, validators, and round trips. Include semantic invariants beyond no-panic: output ordering, validity (e.g. valid UTF-8), determinism on repeated runs, and bounded progress (a callback/loop-count cap on small inputs so infinite loops fail fast). Fuzz pure byte parsers on []byte directly without filesystem/OS calls so fuzz runs fast on the host.
- Benchmarks: build fixtures in b.TempDir() before b.ResetTimer(), iterate with b.Loop(), never hardcode developer-machine paths (like /home/...), call b.ReportAllocs() when allocations matter, and never assume machine-specific directories exist.

Run narrow tests first (-count=1 bypasses cache), set PKG to target package, then widen:

```bash
go test "$PKG" -run TestName -count=1
go test "$PKG" -run TestName -race -count=20
go test -run='^$' -fuzz=FuzzName -fuzztime=30s "$PKG"
go test ./...
go test -race ./...
go test -cover ./...
```

Keep -fuzztime set: -fuzz takes one package and writes failing inputs to testdata/fuzz (keep them). Run fuzz sequentially, never concurrently with benchmarks. If generating benchmark comparison files, never rebuild binaries inside the measurement loop and interleave baseline/new runs (see `go-performance` for benchstat/hyperfine workflow).
