# Answers

1. It is released straight away, which cancels the subscription. Nothing arrives.
2. `CurrentValueSubject` keeps the latest value and sends it to new subscribers. `PassthroughSubject` keeps nothing.
3. A failure ends the publisher it happens in. Inside, only that one request ends. Outside, the whole pipeline ends.
4. It cancels the search for the old text when new text arrives, so old results can't overwrite new ones.

**Stretch**

```swift
text
    .map { $0.trimmingCharacters(in: .whitespaces) }
    .filter { $0.count >= 2 }
    .distinctUntilChanged()
```
