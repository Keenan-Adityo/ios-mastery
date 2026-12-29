# Answers

1. A change in the base class can break every subclass, and a class can only have one parent. Protocols let a type pick several small capabilities.
2. The extension's version, chosen at compile time. Declare the method in the protocol itself if conformers should be able to override it.
3. `map` transforms each element. `compactMap` also drops `nil` results. `flatMap` joins nested sequences into one.
4. The same input always gives the same output, with no side effects.

**Stretch:** either is fine. The loop is easier to debug step by step, and `reduce(into:)` keeps the variable from escaping.
