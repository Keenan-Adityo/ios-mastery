# 17 · async/await and structured concurrency

**Roadmap:** Async / Await, Concurrency, Concurrency (GCD, async/await)

**Goal:** run work in parallel, cancel it properly, and explain what an actor protects.

## Quick check

1. Does `await` block the thread?
2. Do two `await` lines in a row run in parallel?
3. What happens to child tasks when their task group is cancelled? Do they stop by themselves?
4. What is actor reentrancy?

## Refresher

**`await` is a possible pause.** The thread is free to do other work meanwhile. When the function continues, other code may have run, so check your assumptions again.

```swift
let user = try await fetchUser()          // one after the other
let posts = try await fetchPosts()

async let user = fetchUser()              // at the same time
async let posts = fetchPosts()
let page = try await Page(user: user, posts: posts)
```

| Need | Use |
|---|---|
| a fixed number of parallel jobs | `async let` |
| a dynamic number | `withTaskGroup` / `withThrowingTaskGroup` |
| start async work from sync code | `Task { }`, or `.task` in SwiftUI, which also cancels |
| ignore the surrounding actor and priority | `Task.detached`, rarely |

**Structured** means child tasks can't outlive their scope. If one throws out of the group, the others are cancelled and awaited.

**Cancellation is cooperative.** It sets a flag. Your code must check `Task.isCancelled` or call `try Task.checkCancellation()`. `Task.sleep` and `URLSession` already do.

**Isolation.** An `actor` lets one task at a time use its state. `@MainActor` is the actor for UI. `Sendable` marks types that are safe to pass between them. In Swift 6 language mode the compiler reports possible data races as errors.

**Reentrancy.** While an actor method is waiting at an `await`, other calls can enter. So this can download twice:

```swift
if let hit = cache[url] { return hit }
let data = try await download(url)   // another call can get here too
cache[url] = data
```

**Approachable concurrency.** New Xcode 26+ app projects run your code on the main actor by default. Use `@concurrent` on a function that should leave it. Check *Default Actor Isolation* in the build settings when behaviour differs between projects.

## Common mistakes

- `Task { }` in `onAppear` that is never cancelled. Use `.task`.
- Assuming an actor method is one uninterrupted step across an `await`.
- Silencing errors with `@unchecked Sendable`.

## Practice

Work in `Practice/Concurrency.swift`, then run `swift test`.

**Stretch:** limit `fetchAll` to three downloads at a time. Hint: add three child tasks, then add one more each time `next()` returns.
