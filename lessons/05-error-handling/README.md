# 05 · Error handling

**Roadmap:** Error Handling

**Goal:** decide where an error should be created, passed on, translated and shown.

## Quick check

1. What do `try`, `try?` and `try!` each do on failure?
2. When is returning `nil` better than throwing?
3. When would you use `Result` instead of `throws`?
4. When should a program use `precondition` instead of throwing?

## Refresher

Swift errors are ordinary values that conform to `Error`, and `throws` is part of a function's type. The caller can't ignore a failure by accident.

| Situation | Use |
|---|---|
| Absence is normal and needs no explanation | optional |
| The caller should react differently to different failures | `throws` with an error enum |
| You need to store an outcome, or pass it to a callback | `Result` |
| The programmer made a mistake | `precondition` / `fatalError` |

```swift
enum LoginError: Error { case wrongPassword, offline }

do {
    try login()
} catch LoginError.wrongPassword {
    showHint()
} catch {            // everything else
    showGeneric(error)
}
```

**Typed throws** (Swift 6) names the error type: `func login() throws(LoginError)`. It helps in small, closed modules. In public APIs plain `throws` is usually better, because adding a new kind of failure doesn't break callers.

**Translate at boundaries.** A screen shouldn't know about `URLError`. Let the networking layer turn it into something like `.offline`.

## Common mistakes

- `try?` that throws away the only clue about what failed.
- Catching an error deep down, printing it and carrying on as if it worked.
- Showing `error.localizedDescription` from a low layer directly to users.

## Practice

Fill in `Practice/Errors.swift`, then run `swift test`.

**Stretch:** change `parseAge` to typed throws. What gets better at the call site?
