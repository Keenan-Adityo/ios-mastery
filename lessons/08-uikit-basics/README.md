# 08 · UIKit basics

**Roadmap:** UIKit Basics: Components, Views, View Controllers, User Interactions; ViewController Lifecycle

**Goal:** know what to put in each life cycle method, and handle taps and lists.

## Quick check

1. Which runs more than once: `viewDidLoad` or `viewWillAppear`?
2. Why are frames wrong in `viewDidLoad`?
3. What does `prepareForReuse` protect you from?
4. What are the three calls needed to add a child view controller?

## Refresher

A **view** draws and receives touches. A **view controller** manages a screen of views and connects them to data.

| Method | Runs | Use it for |
|---|---|---|
| `loadView` | once | supplying your own root view. Don't call `super` if you do |
| `viewDidLoad` | once | building views, constraints, one-time setup |
| `viewWillAppear` | each time | refreshing data that may have changed |
| `viewIsAppearing` | each time | work that needs the real size and traits |
| `viewDidLayoutSubviews` | often | adjusting to the final frames, kept cheap |
| `viewDidAppear` | each time | starting animations, analytics |
| `viewWillDisappear` / `viewDidDisappear` | each time | stopping work |

**Interactions.** Controls such as `UIButton` use target-action or `UIAction`. Any other view can use a gesture recognizer. `UILabel` and `UIImageView` ignore touches until you set `isUserInteractionEnabled = true`.

**Lists reuse cells.** A cell that scrolls off the screen comes back for another row, so set *every* property each time. The modern way:

```swift
let registration = UICollectionView.CellRegistration<UICollectionViewListCell, Item> { cell, _, item in
    var content = cell.defaultContentConfiguration()
    content.text = item.name
    cell.contentConfiguration = content
}
```

Pair it with a **diffable data source**. You describe the new list in a snapshot, and UIKit works out the inserts and deletes. That removes the classic "invalid number of rows" crash.

## Common mistakes

- Forgetting `super.viewWillAppear(animated)`.
- Adding subviews in `viewWillAppear`. They pile up each time the screen returns.
- Loading an image into a cell without checking the cell still shows that item.

## Practice

Open this folder in Xcode (`xed .`), choose an iPhone simulator, open `Practice/ContactsViewController.swift` and show the preview.

Finish the TODOs. You are done when:

- [ ] the list shows all contacts
- [ ] tapping a row toggles its star, and the row deselects itself
- [ ] scrolling far down and back never shows a star on the wrong row
- [ ] the title shows the number of starred contacts
- [ ] the console order of life cycle events matches what you predicted

**Stretch:** add swipe to delete with `trailingSwipeActionsConfigurationProvider`.
