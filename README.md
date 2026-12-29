# iOS Mastery

Lessons and practice that follow the [roadmap.sh iOS roadmap](https://roadmap.sh/ios), written as a refresher for someone who has done iOS before. The beginner topics are included.

## How to use a lesson

1. Answer the **Quick check** without looking anything up. All correct? Go straight to the practice, or skip the lesson.
2. Read the **Refresher** for whatever you missed.
3. Do the **Practice**. Then compare with `solutions/`.
4. Tick it off below.

| Practice type | What to do |
|---|---|
| `tests` | run `swift test` in the lesson folder. It fails until you solve it |
| `preview` | open the lesson folder in Xcode (`xed .`), choose an iPhone simulator, use the preview and the checklist |
| `tasks` | hands-on steps in Xcode, Terminal or on paper |

Lesson 24 is the exception: its tests pass from the start, because writing them is the exercise.

## Lessons

### Part 1 · Fundamentals

- [ ] 01 [Swift basics](lessons/01-swift-basics/README.md) `tests`
- [ ] 02 [Objective-C and Swift interop](lessons/02-objective-c/README.md) `tests`
- [ ] 03 [OOP, protocols and functional style](lessons/03-oop-and-functional/README.md) `tests`
- [ ] 04 [Memory management](lessons/04-memory-management/README.md) `tests`
- [ ] 05 [Error handling](lessons/05-error-handling/README.md) `tests`
- [ ] 06 [iOS architecture](lessons/06-ios-architecture/README.md) `tasks`
- [ ] 07 [Git and Xcode](lessons/07-git-and-xcode/README.md) `tasks`

### Part 2 · Interfaces

- [ ] 08 [UIKit basics](lessons/08-uikit-basics/README.md) `preview`
- [ ] 09 [UIKit interfaces and navigation](lessons/09-uikit-interfaces-and-navigation/README.md) `preview`
- [ ] 10 [SwiftUI basics](lessons/10-swiftui-basics/README.md) `preview`
- [ ] 11 [SwiftUI navigation](lessons/11-swiftui-navigation/README.md) `preview`
- [ ] 12 [UI design and accessibility](lessons/12-ui-design-and-accessibility/README.md) `preview`
- [ ] 13 [Animation](lessons/13-animation/README.md) `preview`

### Part 3 · Patterns and concurrency

- [ ] 14 [Delegates, closures and callbacks](lessons/14-delegates-and-closures/README.md) `tests`
- [ ] 15 [Architecture patterns](lessons/15-architecture-patterns/README.md) `tests`
- [ ] 16 [GCD and operation queues](lessons/16-gcd-and-operations/README.md) `tests`
- [ ] 17 [async/await and structured concurrency](lessons/17-async-await/README.md) `tests`
- [ ] 18 [Reactive programming: Combine and RxSwift](lessons/18-reactive-programming/README.md) `tests`

### Part 4 · Data and services

- [ ] 19 [JSON and XML](lessons/19-json-and-xml/README.md) `tests`
- [ ] 20 [Networking](lessons/20-networking/README.md) `tests`
- [ ] 21 [Data persistence](lessons/21-data-persistence/README.md) `tests`

### Part 5 · Tools and quality

- [ ] 22 [Dependencies and frameworks](lessons/22-dependencies-and-frameworks/README.md) `tasks`
- [ ] 23 [Code quality tools](lessons/23-code-quality/README.md) `tasks`
- [ ] 24 [Testing](lessons/24-testing/README.md) `tests`
- [ ] 25 [Debugging and profiling](lessons/25-debugging-and-profiling/README.md) `tests`

### Part 6 · Platform and release

- [ ] 26 [Apple frameworks tour](lessons/26-apple-frameworks/README.md) `tasks`
- [ ] 27 [CI/CD and fastlane](lessons/27-ci-cd/README.md) `tasks`
- [ ] 28 [App distribution](lessons/28-app-distribution/README.md) `tasks`
- [ ] 29 [Keeping up to date](lessons/29-keeping-updated/README.md) `tasks`

## Short on time?

These cover what changed most in recent years: **10, 11** (SwiftUI state and navigation), **17** (Swift concurrency), **24** (Swift Testing), **22** (moving from CocoaPods to SPM) and **29** (what is current).
