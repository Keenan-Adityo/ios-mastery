# 11 · SwiftUI navigation

**Roadmap:** Navigation, View Transitions, Navigation Stacks, NavigationView, NavigationLink, Presenting / Dismissing Views

**Goal:** treat navigation as data, so deep links and "back to start" are one line.

## Quick check

1. Why was `NavigationView` replaced?
2. What does `NavigationStack(path:)` allow that a plain stack doesn't?
3. When is `.sheet(item:)` better than `.sheet(isPresented:)`?
4. How does a presented view close itself?

## Refresher

`NavigationView` is deprecated. Use **`NavigationStack`** for a single column and **`NavigationSplitView`** for a sidebar layout.

Links carry a *value*, and the stack decides which screen shows it:

```swift
enum Route: Hashable { case recipe(Recipe), settings }

@State private var path: [Route] = []

NavigationStack(path: $path) {
    List(recipes) { NavigationLink($0.name, value: Route.recipe($0)) }
        .navigationDestination(for: Route.self) { route in
            switch route {
            case .recipe(let recipe): RecipeView(recipe: recipe)
            case .settings: SettingsView()
            }
        }
}
```

Because `path` is ordinary state: `path.append(.settings)` pushes, `path.removeLast()` pops, `path = []` returns to the start, and a deep link just sets the array.

**Modals.** `.sheet`, `.fullScreenCover`, `.alert` and `.confirmationDialog` are driven by state. Prefer `item:` when the sheet shows a particular thing. To close, call `dismiss` from `@Environment(\.dismiss)`.

**Transitions** describe how a view enters and leaves: `.transition(.move(edge: .bottom))`. They only run when the change happens inside an animation. From iOS 18, `.navigationTransition(.zoom(sourceID:in:))` zooms from a thumbnail to its detail screen.

## Common mistakes

- `navigationDestination` inside a `List` row or lazy container, where it may not be loaded. Put it on the `List` itself.
- Nesting a `NavigationStack` inside another one's pushed screen, which gives two bars.
- `isPresented` plus a separate optional for the content. They get out of step, and the sheet opens empty.

## Practice

Open the folder in Xcode and work in `Practice/RecipesView.swift`. You are done when:

- [ ] tapping a recipe pushes its screen, and tapping a related recipe pushes another
- [ ] "Back to all recipes" returns to the list from any depth
- [ ] "Surprise me" opens Pasta → Tomato sauce in one tap, and Back passes through Pasta
- [ ] the note button opens a sheet for the right recipe, using `sheet(item:)`
- [ ] Done closes the sheet

**Stretch:** handle `recipes://pasta/sauce` with `.onOpenURL`. Test it in an app with `xcrun simctl openurl booted "recipes://pasta/sauce"`.
