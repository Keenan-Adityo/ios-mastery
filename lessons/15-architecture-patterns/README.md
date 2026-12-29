# 15 · Architecture patterns

**Roadmap:** Architectural Patterns: MVC, MVP, MVVM, MVVM-C, VIPER, TCA

**Goal:** explain what each pattern moves out of the view, and what that costs.

## Quick check

1. What does "Massive View Controller" mean, and is MVC to blame?
2. What is the main difference between a presenter and a view model?
3. What problem does the C in MVVM-C solve?
4. What makes code testable, whichever pattern you use?

## Refresher

Every pattern answers the same questions: where does state live, who changes it, and who decides which screen is next?

| Pattern | Idea | Good | Cost |
|---|---|---|---|
| **MVC** | the controller connects model and view | least code, UIKit's default | controllers grow |
| **MVP** | a presenter tells a passive view what to show, through a protocol | easy to test | a protocol per screen |
| **MVVM** | a view model exposes state, and the view observes it | fits SwiftUI and Combine | view models can grow too |
| **MVVM-C** | MVVM plus a coordinator that owns navigation | screens don't know each other | more objects to keep alive |
| **VIPER** | View, Interactor, Presenter, Entity, Router | strict roles for big teams | five parts, even for a simple screen |
| **TCA** | state + actions + reducer + store, a third-party library | predictable, very testable | steep learning curve, a deep dependency |

**What matters more than the name**

1. Logic doesn't import UIKit or SwiftUI.
2. Dependencies are passed in, not created inside. A test can then pass a fake.
3. State is one value that can't contradict itself.

```swift
@MainActor @Observable
final class ProfileModel {
    private(set) var state: LoadState = .idle
    private let api: any ProfileAPI                 // passed in
    init(api: any ProfileAPI) { self.api = api }
}
```

**A sensible default:** plain SwiftUI state for simple screens, a view model once there is loading, errors or rules to test. In a team, consistency beats the perfect pattern.

## Common mistakes

- A view model that imports SwiftUI and returns `Color`s and `Font`s.
- A protocol for everything. Add one where you need a fake or a second implementation.
- Choosing VIPER or TCA for a three-screen app, unless learning it is the point.

## Practice

`Practice/TodosViewModel.swift` has the outline of a view model for a to-do screen. Implement it, then run `swift test`. The tests use a fake repository, so there is no network and no UI.

Rule to respect: toggling updates the screen at once, then saves. If saving fails, the change is undone and a message appears.

**Stretch:** write the SwiftUI view for it in under 40 lines. Then sketch the same screen as MVP. Which types appear, and which disappear?
