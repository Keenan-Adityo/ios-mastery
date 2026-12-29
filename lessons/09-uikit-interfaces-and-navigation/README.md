# 09 · UIKit interfaces and navigation

**Roadmap:** Storyboards, Xibs, Interface Builder, IBOutlets, IBActions, Auto Layout, Navigation Controllers, Segues, Navigation Stacks, Pushing/Presenting, Modals, View Transitions

**Goal:** lay out a screen in code and pass data between screens in both directions.

## Quick check

1. Which three things must Auto Layout know about each view?
2. What is the difference between content hugging and compression resistance?
3. When do you push, and when do you present?
4. Why are outlets usually `weak var ... !`?

## Refresher

**Three ways to build UI**

| | Good for | Cost |
|---|---|---|
| Storyboard | seeing several screens and their flow | merge conflicts, stringly typed identifiers |
| Xib | one reusable view or cell | still XML, linked at runtime |
| Code | teams, reuse, reviews | no picture without a preview |

An `@IBOutlet` connects a view to a property. An `@IBAction` connects an event to a method. If the connection is broken, you find out at runtime: *"this class is not key value coding-compliant for the key…"*.

**Auto Layout** solves equations. Each view needs an unambiguous x, y, width and height. Labels and buttons have an intrinsic size, so they often need only a position.

```swift
label.translatesAutoresizingMaskIntoConstraints = false
NSLayoutConstraint.activate([
    label.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
    label.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
])
```

- **Hugging:** resists growing beyond its content.
- **Compression resistance:** resists being cut smaller than its content.
- Use `leading`/`trailing`, not `left`/`right`, so right-to-left languages work.
- Use `UIStackView` before writing many constraints by hand.

**Navigation.** *Push* moves deeper in a hierarchy, with a Back button. *Present* starts a separate task that the user finishes or cancels. A **segue** is the storyboard version of either. Pass data in `prepare(for:sender:)`.

**Passing data.** Forward: set it in the initializer. Back: use a closure or a delegate (lesson 14).

**Custom transitions** use `UIViewControllerTransitioningDelegate` and an animator object. Since iOS 18, `preferredTransition = .zoom { ... }` gives you a zoom without one.

## Common mistakes

- Forgetting `translatesAutoresizingMaskIntoConstraints = false`, then seeing "Unable to simultaneously satisfy constraints".
- Constraining to `view.topAnchor` instead of the safe area.
- Making every constraint required. Lower one priority to 999 or less when a rule may bend.

## Practice

Open the folder in Xcode and work in `Practice/ProfileViewController.swift`. You are done when:

- [ ] the avatar is 80×80 beside the name and bio, using stack views
- [ ] a long bio wraps and the avatar keeps its size
- [ ] nothing sits under the navigation bar, in portrait or landscape
- [ ] Edit presents a sheet with Cancel and Save
- [ ] Save updates the name on the first screen, and Cancel changes nothing
- [ ] the console shows no constraint warnings

**Stretch:** build the same profile header in a Xib. Break one outlet on purpose and read the crash message.
