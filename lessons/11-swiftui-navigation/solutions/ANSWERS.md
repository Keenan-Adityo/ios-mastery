# Answers

1. Programmatic navigation was awkward (one `isActive` flag per link), and its column behaviour was unclear. `NavigationStack` and `NavigationSplitView` split those jobs.
2. Reading and changing the whole stack from code: deep links, pop to root, restoring where the user was.
3. When the sheet shows a specific item. The item and "is it open" become one value, so they can't disagree.
4. With `@Environment(\.dismiss) private var dismiss`, then `dismiss()`.
