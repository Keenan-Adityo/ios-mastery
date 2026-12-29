# 23 · Code quality tools

**Roadmap:** Code Quality Tools, Linting: SwiftLint, SwiftFormat, Tailor

**Goal:** let tools handle style, so reviews can be about behaviour.

## Quick check

1. What is the difference between a linter and a formatter?
2. Why run them in CI as well as on your own machine?
3. How would you introduce SwiftLint to a project with 3,000 violations?

## Refresher

| Tool | Does | Notes |
|---|---|---|
| **SwiftLint** | reports risky or inconsistent code | community tool, many rules, configured in `.swiftlint.yml` |
| **SwiftFormat** (Nick Lockwood) | rewrites code to one style | community tool, very configurable |
| **swift-format** (Swift project) | formats and lints | included with the toolchain: `swift format` |
| **Tailor** | an old Swift linter | not maintained. You only need to recognise the name |

SwiftFormat and swift-format are two different tools with almost the same name.

```sh
swift format --in-place --recursive Sources    # rewrite
swift format lint --strict --recursive Sources # fail on problems, good for CI
```

Pick **one** formatter. Two will undo each other's work.

**The compiler is your best linter.** Swift 6 language mode finds data races, and *Treat Warnings as Errors* in CI stops warnings from piling up.

## Common mistakes

- Turning on every rule at once. People learn to ignore the output.
- Mixing a big reformat with a logic change in one commit. Nobody can review that.
- `// swiftlint:disable` without a reason.

## Practice

1. Run `swift format lint --recursive .` in one of your finished lessons. Read each warning and decide: fix it, or disagree with the rule?
2. Print the default configuration with `swift format dump-configuration`. Save it as `.swift-format`, change the line length and indentation, then format again.
3. Install SwiftLint (`brew install swiftlint`) and write a `.swiftlint.yml` that opts in to `force_unwrapping`. Run it on your lessons.
4. Write a Git pre-commit hook that blocks a commit when the lint fails.

**Stretch:** write a custom SwiftLint rule with a regular expression that forbids `print(`.
