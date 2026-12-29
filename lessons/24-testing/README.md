# 24 · Testing

**Roadmap:** Unit & UI Testing, XCTest, XCUITest, Test Plan & Coverage

**Goal:** write tests that fail when the behaviour breaks, and only then.

## Quick check

1. What is the difference between `#expect` and `#require`?
2. When do you still need XCTest?
3. Does 100% coverage mean the code is well tested?
4. Why avoid `sleep` in tests?

## Refresher

| | Swift Testing | XCTest |
|---|---|---|
| Test | `@Test func` | `func test...()` in an `XCTestCase` |
| Check | `#expect(a == b)` | `XCTAssertEqual(a, b)` |
| Stop on failure | `try #require(value)` | `try XCTUnwrap(value)` |
| Several inputs | `@Test(arguments:)` | a loop |
| Setup | `init` of the suite | `setUp()` |
| UI and performance tests | no | yes |

Both can live in the same target. Swift Testing runs tests in parallel by default, so shared state shows up quickly.

**A good unit test** has one reason to fail, needs no network or clock, and reads as arrange, act, assert. Test behaviour that callers can see, not private details.

**Test doubles.** A *stub* returns fixed answers. A *fake* works in a simple way, such as an in-memory store. A *spy* records calls. A *mock* checks expected calls. Prefer stubs and fakes, because tests with many mocks repeat the implementation.

**XCUITest** drives the real app from a separate process:

```swift
let app = XCUIApplication()
app.launchArguments = ["-uiTesting"]
app.launch()
app.buttons["addItem"].tap()                      // accessibilityIdentifier
XCTAssertTrue(app.staticTexts["Milk"].waitForExistence(timeout: 2))
```

They are slow and break more easily, so keep them for the few most important flows.

**Test plans** (`.xctestplan`) say which tests run, with which languages, sanitizers and repetitions. **Coverage** shows what was *never* run. It can't show that the results were checked.

## Common mistakes

- A test with no real assertion. It raises coverage and proves nothing.
- Tests that depend on each other's order.
- Finding UI elements by visible text, which breaks in other languages.

## Practice

This time the code is finished and *you* write the tests. `Practice/Cart.swift` contains the rules as comments.

1. Write tests in `Tests/CartTests.swift`. Use `@Test(arguments:)` at least once.
2. Run `swift test --enable-code-coverage`.
3. Now test your tests. Make each change below, one at a time, and run again. **At least one test must fail each time.** Undo the change afterwards.

| # | Change in `Cart.swift` |
|---|---|
| 1 | `subtotal >= 5_000` → `subtotal > 5_000` |
| 2 | remove the `guard quantity > 0` line |
| 3 | `quantity: existing + quantity` → `quantity: quantity` |
| 4 | `subtotal == 0 ? 0 :` → remove, so an empty cart pays shipping |
| 5 | `code.uppercased()` → `code` |

**Stretch:** in an app, write one UI test for the shopping list from lesson 10, using accessibility identifiers.
