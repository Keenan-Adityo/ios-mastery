# 18 · Reactive programming: Combine and RxSwift

**Roadmap:** Reactive Programming; Combine: Publishers / Subscribers, Operators & Pipelines, Combine and MVVM; RxSwift: Observables & Observers, Subjects, Operators, Schedulers, RxSwift with MVVM

**Goal:** read a pipeline from top to bottom, and translate between Combine and RxSwift.

## Quick check

1. What happens if you don't store the `AnyCancellable` from `sink`?
2. What is the difference between `PassthroughSubject` and `CurrentValueSubject`?
3. Why put `catch` *inside* a `flatMap`?
4. What does `switchToLatest` do for a search field?

## Refresher

A **publisher** sends values over time, then finishes or fails, once. **Operators** transform the stream. A **subscriber** receives it. Nothing happens until someone subscribes.

```swift
$query                                                  // @Published property
    .debounce(for: .milliseconds(300), scheduler: DispatchQueue.main)
    .removeDuplicates()
    .map { api.search($0).replaceError(with: []) }      // a publisher for each query
    .switchToLatest()                                   // drop the older request
    .receive(on: DispatchQueue.main)
    .sink { [weak self] in self?.results = $0 }
    .store(in: &cancellables)
```

**A failure ends the stream.** If a request fails outside the inner publisher, the whole pipeline is over and the search field goes dead. Handle errors inside.

**The same ideas in RxSwift**

| Combine | RxSwift |
|---|---|
| `Publisher` | `Observable` |
| `sink` | `subscribe(onNext:)` |
| `AnyCancellable`, `store(in:)` | `Disposable`, `disposed(by: disposeBag)` |
| `PassthroughSubject` | `PublishSubject` |
| `CurrentValueSubject` | `BehaviorSubject` (`BehaviorRelay` can't fail) |
| `switchToLatest` after `map` | `flatMapLatest` |
| `removeDuplicates` | `distinctUntilChanged` |
| `subscribe(on:)` / `receive(on:)` | `subscribe(on:)` / `observe(on:)` |
| scheduler: `DispatchQueue.main` | `MainScheduler.instance` |

Two differences: Combine publishers have a typed `Failure` and support back pressure. RxSwift has neither, but comes with RxCocoa for UIKit bindings.

**In MVVM**, the view model turns inputs into outputs with a pipeline, and the view binds to them.

**When to use it now.** For one result use `async`. For new SwiftUI state use `@Observable`. Combine is still useful for combining and timing several streams, and plenty of existing apps rely on it or on RxSwift. The `swift-async-algorithms` package offers `debounce` and `merge` for async sequences.

## Common mistakes

- A `sink` on `self` without `[weak self]`, stored on `self`.
- Several `sink`s inside each other. Use `flatMap` or `combineLatest`.
- `receive(on:)` too early, so slow work runs on the main thread.

## Practice

Work in `Practice/Pipelines.swift`, then run `swift test`.

**Stretch:** rewrite `searchTerms` in RxSwift using the table, on paper.
