# 12 · UI design and accessibility

**Roadmap:** UI Design, HIG, Accessibility (Accessibility Inspector, VoiceOver, Dynamic Type)

**Goal:** build a screen that works with VoiceOver and the largest text size.

## Quick check

1. What is the smallest recommended tap target?
2. What does VoiceOver read for `Image(systemName: "trash")` in a button with no label?
3. Why use `.font(.body)` instead of `.font(.system(size: 17))`?
4. What is wrong with showing errors only by turning a field red?

## Refresher

**Human Interface Guidelines.** Apple's rules of thumb. The ones that matter most often:

- Use standard components first. People already know them, and they adapt to new iOS designs, such as Liquid Glass since iOS 26.
- Tap targets of at least 44×44 points.
- Respect safe areas, Dark Mode and the user's text size.
- Use semantic colours (`.primary`, `Color(.systemBackground)`) instead of fixed ones.
- Ask for permissions when the feature is used, not at launch.

**VoiceOver** reads each element as *label, value, trait, hint*: "Volume, 40 percent, adjustable".

| Modifier | Use it to |
|---|---|
| `.accessibilityLabel("Delete")` | name something that has only an icon |
| `.accessibilityValue("3 of 5")` | say its current value |
| `.accessibilityElement(children: .combine)` | read a card as one item |
| `.accessibilityHidden(true)` | skip decoration |
| `.accessibilityAddTraits(.isHeader)` | allow jumping between headings |

**Dynamic Type.** Use text styles, avoid fixed heights, let text wrap. `@ScaledMetric` scales spacing and icons too. When a row runs out of width, switch the layout with `ViewThatFits` or `dynamicTypeSize.isAccessibilitySize`.

**Don't rely on one signal.** Pair colour with an icon or text. Check `accessibilityReduceMotion` before large animations.

**Testing.** Accessibility Inspector (Xcode ▸ Open Developer Tool) can audit the simulator. UI tests can call `try app.performAccessibilityAudit()`. Nothing replaces five minutes with VoiceOver on a real phone.

## Common mistakes

- Putting the type in the label: "Delete button" is read as "Delete button, button".
- `onTapGesture` on a `Text`. VoiceOver doesn't know it is a button. Use `Button`.
- `.lineLimit(1)` on text that people need to read.

## Practice

`Practice/ProductCard.swift` looks fine and fails many people. Open it in Xcode, list every problem you see *before* editing, then fix them. You are done when:

- [ ] the preview at the largest accessibility size shows all text, uncut
- [ ] the rating is read once, as "Rated 4 out of 5"
- [ ] the favourite button has a name, a state and a 44-point target
- [ ] stock status doesn't depend on colour alone
- [ ] it is readable in Dark Mode

**Stretch:** turn on VoiceOver on your phone and buy nothing in your favourite shop app. Note what was hard.
