# 03 · OOP, protocols and functional style

**Roadmap:** OOP, Functional Programming

**Goal:** choose between inheritance, protocols and functions on purpose.

## Quick check

1. Name one problem with deep class inheritance that protocols avoid.
2. A method exists only in a protocol *extension*, not in the protocol. Which version runs when you call it through `any P`?
3. What is the difference between `map`, `compactMap` and `flatMap`?
4. What makes a function "pure"?

## Refresher

**OOP** groups state with the behaviour that protects it. Swift supports classes, inheritance and `override`, but a class has only one superclass, and subclasses depend on its internals.

**Protocols** describe what a type *can do*. Any struct, enum or class can adopt several, and extensions can supply default behaviour:

```swift
protocol Priced { var cents: Int { get } }

extension Priced {
    var label: String { "$\(Double(cents) / 100)" }
}
```

A useful side effect: code that depends on a protocol can be tested with a fake (lesson 15).

**Functional style** describes the result instead of the steps:

```swift
let total = orders.filter(\.isPaid).map(\.cents).reduce(0, +)
```

The benefit is not fewer lines. There is no changing variable to track. If a chain gets hard to read, a `for` loop is fine.

**Higher-order functions** take or return functions. You use them daily: `sorted(by:)`, SwiftUI's `Button(action:)`, completion handlers.

## Common mistakes

- A base class made only to share helper code. Use a protocol extension or a plain function.
- A protocol with one conformer and no test fake. It adds a layer and buys nothing yet.
- `reduce` that builds an array or dictionary by copying it each step. Use `reduce(into:)`.

## Practice

Fill in `Practice/Orders.swift`, then run `swift test`.

**Stretch:** rewrite `totalByCustomer` with a `for` loop. Which one would you rather read in a review?
