# Answers

1. `if let` unwraps for one branch. `guard let` unwraps for the rest of the scope and forces an early exit. `??` supplies a fallback value.
2. `a` is still `[1]`. Arrays are value types, so `b` is an independent copy. The storage is only really copied when one is mutated (copy-on-write).
3. When identity or shared mutable state matters, when you need `deinit`, or when a framework requires it (such as `UIViewController`).
4. That it is one specific concrete type, fixed at compile time. `any` can hold different types over time and is accessed through a box.
