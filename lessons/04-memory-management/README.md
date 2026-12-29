# 04 · Memory management

**Roadmap:** Memory Management, Capturing Values & Memory Mgmt.

**Goal:** spot a retain cycle by reading code, and fix it with the right tool.

## Quick check

1. When exactly does ARC free an object?
2. What is the difference between `weak` and `unowned`?
3. Does every closure that uses `self` need `[weak self]`?
4. What does `[count]` in a capture list do to a `var count`?

## Refresher

**ARC** (Automatic Reference Counting) counts the strong references to each class instance. At zero the instance is freed immediately and `deinit` runs. There is no garbage collector, so two objects that hold each other never reach zero. That is a **retain cycle**.

The usual shapes:

```
Parent ──strong──▶ Child ──strong──▶ Parent        fix: weak var parent
Object ──strong──▶ stored closure ──strong──▶ Object   fix: [weak self]
```

```swift
loader.onFinish = { [weak self] image in
    guard let self else { return }   // strong again, only while this runs
    self.show(image)
}
```

**Is there a cycle?** Ask: does `self` own the closure, directly or through something it owns? `UIView.animate { self... }` is fine, because nobody stores the closure on `self`. It only keeps `self` alive until it has run.

**Captures** hold the *variable*, not its value, so a closure sees later changes. A capture list `[count]` copies the value at creation time.

## Common mistakes

- `[weak self]` everywhere by reflex. It hides the ownership question and can silently skip work.
- `unowned` for something that can outlive its owner. That is a crash.
- A long-running `Task` with a loop that uses `self`: `self` stays alive until the loop ends. Cancel it.

## Practice

`Practice/Leaks.swift` works but leaks in three places. Find each cycle on paper first (draw the arrows), then fix it. Run `swift test`; the tests check that objects are really freed.

**Stretch:** in any app, open Xcode's Debug Memory Graph (the three-node icon in the debug bar) and find who holds a view controller.
