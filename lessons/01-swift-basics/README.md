# 01 · Swift basics

**Roadmap:** Pick a Language, Swift, History and Why Swift, Benefits over Objective-C, Swift Basics

**Goal:** be fluent again in optionals, enums, value types and generics.

## Quick check

If you can answer all of these, go straight to the practice. Answers: `solutions/ANSWERS.md`.

1. What is the difference between `if let`, `guard let` and `??`?
2. `let a = [1]; var b = a; b.append(2)`. What is `a`, and why?
3. When would you choose a class over a struct?
4. What does `some Collection` promise that `any Collection` does not?

## Refresher

**Why Swift exists.** Apple introduced Swift in 2014 to replace Objective-C as the default. Objective-C lets you message `nil`, mix types in arrays and forget cases, and you find out at runtime. Swift moves many of those mistakes to compile time.

**Optionals** put "there may be no value" in the type, so the compiler makes you handle it.

```swift
func greet(_ name: String?) -> String {
    guard let name, !name.isEmpty else { return "Hello, stranger" }
    return "Hello, \(name)"   // name is a plain String from here on
}
```

**Value types.** Structs and enums are copied on assignment, so no other code can change your copy. Classes are shared by reference. Start with a struct. Use a class when identity matters: two variables must refer to the *same* thing.

**Enums with associated values** make invalid states impossible to write down:

```swift
enum LoadState {
    case idle, loading
    case loaded([String])
    case failed(String)
}
```

Compare that with three separate properties (`isLoading`, `items`, `error`), which can contradict each other.

**Generics** keep type information. `some P` means one specific type that the compiler knows. `any P` is a box that can hold any conforming type and can change at runtime. Prefer `some` until you need to mix types.

## Common mistakes

- Force unwrapping (`!`) because "it's never nil". Use `guard` and decide what should happen.
- Adding `default:` to a switch over your own enum. You lose the compiler error when you add a case.
- Expecting a struct inside an array to change when you mutate a copy of it.

## Practice

Fill in the TODOs in `Practice/SwiftBasics.swift`, then run this from the lesson folder:

```sh
swift test
```

**Stretch:** make `mostCommon` break ties by whichever element appeared first.
