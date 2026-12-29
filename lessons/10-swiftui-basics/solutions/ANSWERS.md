# Answers

1. `@State`: this view. `@Binding`: someone else, and this view can read and write it.
2. Yes. `.padding().background(.blue)` colours the padding, and the reverse doesn't.
3. The `@Observable` macro. Views update only for the properties they actually read, and there is less to annotate.
4. The id is the position, not the item. Deleting or moving rows makes SwiftUI match state and animations to the wrong item, and stale indices can crash.
