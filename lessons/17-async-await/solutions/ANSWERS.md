# Answers

1. No. The function is suspended and the thread can do other work.
2. No. The second starts after the first finishes. Use `async let` or a task group.
3. They are marked as cancelled, but only stop if they check for it, or call something that does.
4. While an actor method waits at an `await`, other calls to the actor can run. State may have changed when it continues.

**Note on `withTimeout`:** the group still waits for `work` to end. Work that ignores cancellation will delay the timeout. That is the price of structured concurrency.
