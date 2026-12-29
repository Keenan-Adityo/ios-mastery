# 16 · GCD and operation queues

**Roadmap:** Concurrency and Multithreading, GCD, Operation Queues

**Goal:** read and maintain queue-based code safely. New code should normally use lesson 17.

## Quick check

1. What do `sync` and `async` decide, and what do serial and concurrent decide?
2. What happens if you call `DispatchQueue.main.sync` on the main thread?
3. What is a data race?
4. What can `OperationQueue` do that plain GCD makes hard?

## Refresher

**GCD** gives you queues of work, not threads.

- **serial / concurrent** is about the queue: one block at a time, or several.
- **sync / async** is about the caller: wait for the block, or carry on.

```swift
DispatchQueue.global(qos: .userInitiated).async {
    let image = decode(data)                       // slow work off the main thread
    DispatchQueue.main.async { imageView.image = image }   // UI on the main thread
}
```

**Data race:** two threads use the same memory at the same time, and at least one writes. Ways to protect shared state:

| Tool | Note |
|---|---|
| serial queue | `queue.sync { }` around every read *and* write |
| concurrent queue with `.barrier` | many readers, one writer |
| `Mutex` (Synchronization, iOS 18) or `OSAllocatedUnfairLock` (iOS 16) | fast, for short sections |
| `actor` | the modern default |

**`DispatchGroup`** waits for several jobs: `enter()` before each, `leave()` exactly once when done, then `notify(queue:)`.

**`OperationQueue`** builds on GCD and adds dependencies, cancellation and `maxConcurrentOperationCount`.

**Thread explosion:** many blocks that *wait* on a concurrent queue make GCD create more threads, up to its limit. Avoid blocking inside queue work, especially with semaphores.

## Common mistakes

- `queue.sync` from within the same serial queue. That is a deadlock.
- Protecting writes but not reads.
- Updating UI from a background queue. The Main Thread Checker reports it in Debug.

## Practice

Work in `Practice/Queues.swift`, then run `swift test`. Also try `swift test --sanitize=thread`, which reports data races even when the result happens to be right.

**Stretch:** remove the protection from your counter and run with the thread sanitizer. Read the report: which two accesses clash?
