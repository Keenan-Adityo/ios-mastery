# 10 · SwiftUI basics

**Roadmap:** Declarative Syntax, Components, State Management, Data Binding, Building Interfaces, Views and Modifiers

**Goal:** always know who owns a piece of state.

## Quick check

1. Who owns the data with `@State`? With `@Binding`?
2. Does modifier order matter? Give an example.
3. What replaced `ObservableObject` and `@Published`, and what got better?
4. Why is `ForEach(items.indices, id: \.self)` risky?

## Refresher

**Declarative** means you describe the UI for the current state. When state changes, SwiftUI calls `body` again and updates what differs. You never write "now hide the spinner".

```swift
if isLoading { ProgressView() } else { List(items) { Text($0.name) } }
```

**Views are cheap values**, created often. Keep `body` free of side effects and slow work.

**Modifiers wrap** the view and return a new one, so order matters. `.padding().background(.blue)` colours the padding too. `.background(.blue).padding()` doesn't.

**Which property wrapper?**

| Need | Use |
|---|---|
| this view owns a simple value | `@State private var` |
| this view owns a model object | `@State private var model = Model()` with `@Observable` |
| edit a value someone else owns | `@Binding` |
| get bindings into an `@Observable` object you were given | `@Bindable` |
| only read what you were given | plain `let` |
| shared far down the tree | `@Environment` |

**`@Observable`** (iOS 17) tracks which properties each `body` reads, so a view updates only when one of *those* changes. In older code you will see `ObservableObject`, `@Published`, `@StateObject` (owns) and `@ObservedObject` (borrows). There, any published change updates every observing view.

**Identity.** SwiftUI matches views between updates by position or `id`. If the id changes, state is lost and the view is recreated. Use stable ids from your data.

## Common mistakes

- Copying a parent's value into `@State` in `init`, then wondering why it never updates.
- A model object created with a plain `let` in a view, so it is recreated on every update.
- `AnyView` or an `if` around modifiers, which changes identity and breaks animation.

## Practice

Open the folder in Xcode and work in `Practice/ShoppingListView.swift`. You are done when:

- [ ] typing and pressing Add inserts an item and clears the field
- [ ] Add is disabled for blank text
- [ ] tapping a row's checkmark updates the row *and* the counter
- [ ] swipe to delete works
- [ ] `ItemRow` gets a `@Binding` and knows nothing about the model

**Stretch:** add `let _ = Self._printChanges()` at the top of each `body`. Which views update when you type?
