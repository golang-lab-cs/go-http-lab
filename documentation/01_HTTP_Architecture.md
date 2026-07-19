# 01 HTTP Architecture

## Concepts

`cmd/server` is the executable composition root. Domain code lives under `internal`, which the Go toolchain prevents external modules from importing. Packages represent cohesive capabilities, not Java-style layers populated with one type each. Dependencies will be passed explicitly and interfaces will be declared by consumers.

## Internal Architecture

The final request path is `net/http server -> middleware -> handler -> service -> repository/client`. Configuration and logging are process-level dependencies. Models crossing transport boundaries are kept distinct from internal behavior where that distinction provides value.

## Java Comparison

There is no Spring application context, component scan, proxy-based advice, or servlet container. `main` performs the work normally hidden in auto-configuration. Go favors concrete types until polymorphism is required; creating `FooService` plus `FooServiceImpl` by default is noise.

## Runtime Behavior

The Go runtime multiplexes goroutines onto OS threads using its G-M-P scheduler. `net/http` creates goroutines for accepted connections and request work; there is no Tomcat-style fixed request worker pool. Blocking syscalls integrate with the runtime network poller where possible.

## Memory Model

Goroutine stacks begin small and grow. Stack residence is chosen by escape analysis, not by whether a value was written with `new`. Shared mutable data still requires synchronization; goroutine creation alone does not make publication safe.

## Common Pitfalls

- Reproducing Spring package and interface ceremony.
- Using global mutable dependencies.
- Treating goroutines as free or unbounded.
- Exposing `internal` implementation details as public API.

## Production Best Practices

Keep the composition root explicit, package APIs narrow, ownership clear, and dependencies acyclic. Make lifecycle and shutdown visible in `main`.

## Interview Questions

1. What does an `internal` directory enforce?
2. How does the G-M-P scheduler differ from a servlet worker pool?
3. Why should interfaces normally be owned by consumers?

## Practice Summary

The project is a buildable Go module with an explicit executable boundary. Business behavior deliberately comes later.

## Commands Used

```text
gofmt ./...
go vet ./...
go test -v ./...
go test -race ./...
```
