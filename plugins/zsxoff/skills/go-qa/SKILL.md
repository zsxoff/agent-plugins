---
name: go-qa
description: "Go testing guide. Use for writing, editing, or reviewing *_test.go files, running tests, race checks, or coverage."
---

# go-qa

- Touch only task tests; read go.mod and nearby tests to match module Go version and conventions.
- Test behavior affected by change (happy, boundary, error cases), not implementation details.
- Table-driven t.Run subtests for shared cases; t.Helper() in helpers.
- Use stdlib testing (t.TempDir, t.Setenv, t.Cleanup, net/http/httptest); external assert/mock libs only if already in go.mod.
- Prefer small fakes and consumer interfaces over mock frameworks.
- Hermetic tests: no external services, fixed ports, or wall clock; use 127.0.0.1:0 and injected clocks.
- Assert errors via errors.Is/errors.As (not strings); show got/want with slices.Equal, maps.Equal, or reflect.DeepEqual.
- Avoid time.Sleep: use synchronization, testing/synctest (synctest.Test, Go >=1.25), or bounded polling with a deadline.
- Use t.Parallel only without shared state, t.Setenv, or other global changes.
- Use -race on concurrency (goroutines/channels/sync) changes and narrow flake repros (-count=20); fix causes, never blindly retry, sleep, skip, or weaken assertions.
- Add FuzzXxx(f *testing.F) fuzz targets for parsers, decoders, validators, and round trips.

Run narrow tests first (-count=1 bypasses cache), set PKG to target package, then widen:

```bash
go test "$PKG" -run TestName -count=1
go test "$PKG" -run TestName -race -count=20
go test -run='^$' -fuzz=FuzzName -fuzztime=30s "$PKG"
go test ./...
go test -race ./...
go test -cover ./...
```

Keep -fuzztime set: -fuzz takes one package and writes failing inputs to testdata/fuzz (keep them).
