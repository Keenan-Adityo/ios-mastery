# 14 · Delegates, closures and callbacks

**Roadmap:** Delegate Pattern, Implementing Delegates, Callbacks, Closures, Understanding and Using Closures, Callback Hell

**Goal:** choose between a delegate, a closure and `async`, and convert one into another.

## Quick check

1. Why must a delegate protocol inherit from `AnyObject` before you can write `weak var delegate`?
2. What does `@escaping` tell you?
3. When is a delegate a better fit than a closure?
4. How many times must a checked continuation be resumed?

## Refresher

All three answer the question "how do I tell someone that something happened?"

| Pattern | Fits when |
|---|---|
| Delegate | many related events, an ongoing relationship, questions back ("should I select this?") |
| Closure | one event, handled right where it is set up |
| `async` function | one result, one time |
| `AsyncStream` / Combine | many values over time |

**Delegate, in full**

```swift
protocol PickerDelegate: AnyObject {
    func picker(_ picker: Picker, didChoose color: String)
}

final class Picker {
    weak var delegate: PickerDelegate?
}
```

By convention the sender is the first argument, so one delegate can serve several pickers.

**Closures** are functions you can store. A non-escaping closure runs before the function returns. An `@escaping` one may be kept for later, so think about what it captures (lesson 04).

**Callback hell.** Each step nests inside the last, and errors must be forwarded by hand at every level. Forget one `completion(...)` and the caller waits forever. `async`/`await` makes the same steps read from top to bottom, and the compiler checks that you return or throw.

**The bridge** from old to new is a continuation:

```swift
func load() async throws -> Data {
    try await withCheckedThrowingContinuation { continuation in
        legacyLoad { result in continuation.resume(with: result) }
    }
}
```

## Common mistakes

- A strong `delegate`, which usually creates a retain cycle.
- A code path that never calls its completion handler, or calls it twice.
- Calling a completion handler sometimes synchronously and sometimes later.

## Practice

Work in `Practice/Callbacks.swift`, then run `swift test`.

**Stretch:** rewrite `totalSpent` using the callback API only. Count the levels and the places where an error could get lost.
