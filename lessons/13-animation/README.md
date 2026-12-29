# 13 · Animation

**Roadmap:** Core Animation, Basics / Creating Animations, Lottie

**Goal:** pick the simplest animation tool that does the job, and know what runs underneath.

## Quick check

1. What are the model layer and the presentation layer?
2. Why does a `CABasicAnimation` jump back when it ends?
3. What is the difference between `withAnimation` and `.animation(_:value:)`?
4. When is Lottie worth adding?

## Refresher

| Tool | Use it for |
|---|---|
| SwiftUI `withAnimation`, `.animation(_:value:)` | state changes in SwiftUI |
| `UIView.animate`, `UIViewPropertyAnimator` | UIKit. The second can pause, reverse and follow a finger |
| Core Animation (`CALayer`) | paths, strokes, gradients, 3D, exact timing |
| Lottie | detailed vector animations made by a designer |

**Core Animation.** Every `UIView` is backed by a `CALayer`. You set the *model* value, and the system animates a separate *presentation* copy outside your process. That is why animations stay smooth while your main thread is briefly busy.

```swift
let animation = CABasicAnimation(keyPath: "strokeEnd")
animation.fromValue = 0
animation.toValue = 1
animation.duration = 0.6
ring.strokeEnd = 1                      // set the final value on the model
ring.add(animation, forKey: "fill")     // the animation only covers the journey
```

**SwiftUI** animates between two states. `withAnimation { isOpen.toggle() }` animates everything that this change affects. `.animation(.spring, value: isOpen)` animates only that view, when that value changes. For several steps use `PhaseAnimator` or `KeyframeAnimator` (iOS 17).

**Lottie** plays JSON files exported from After Effects. It is a third-party package from Airbnb. Worth it for onboarding art, too much for a button bounce. SF Symbols already animate with `.symbolEffect(.bounce, value:)`.

**Performance.** `transform` and `opacity` are cheap. Animating size triggers layout each frame. For shadows, set `shadowPath`.

## Common mistakes

- `fillMode = .forwards` with `isRemovedOnCompletion = false` to stop the jump. The model value is still wrong, so taps and later animations misbehave.
- `.animation(.default)` without `value:`. It is deprecated because it animates everything.
- Ignoring Reduce Motion.

## Practice

Open the folder in Xcode.

1. `Practice/ProgressRingView.swift` (Core Animation): animate the ring from its current value to the new one. Calling it again halfway must not jump.
2. `Practice/LikeButton.swift` (SwiftUI): the heart springs up and settles when liked. With Reduce Motion on, only the colour changes.

- [ ] the ring keeps its final value after the animation
- [ ] pressing the button quickly several times looks continuous
- [ ] the heart doesn't animate on first appearance

**Stretch:** in the simulator, turn on Debug ▸ Slow Animations and look for jumps.
