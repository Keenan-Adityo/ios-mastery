# 22 · Dependencies and frameworks

**Roadmap:** Dependency Manager (Swift Package Manager, CocoaPods, Carthage); Frameworks & Library (Static Library, Dynamic Library, XCFramework)

**Goal:** add, pin and build a dependency, and explain what linking does to your app.

## Quick check

1. Why commit `Package.resolved` for an app?
2. What is the difference between a static and a dynamic library at launch?
3. What problem does an XCFramework solve?
4. What does "up to next major" allow?

## Refresher

| Manager | How it works | Today |
|---|---|---|
| **Swift Package Manager** | built into Xcode, `Package.swift` | the default |
| **CocoaPods** | `Podfile`, creates a workspace | its public registry was scheduled to become read-only on 2 December 2026. Existing pods still install, but new versions are no longer published there. Plan a move to SPM |
| **Carthage** | builds frameworks, you link them yourself | rare, in older projects |

With CocoaPods, open the `.xcworkspace`, not the `.xcodeproj`. `pod install` respects `Podfile.lock`. `pod update` moves to newer versions.

**Versions** follow semantic versioning: *major.minor.patch*. "Up to next major" from 2.3.0 allows 2.9 but not 3.0. `Package.resolved` records the exact versions, so teammates and CI build the same thing.

**Static or dynamic**

| | Static | Dynamic |
|---|---|---|
| Code ends up | copied into the app binary | in a separate file, loaded at launch |
| Launch | faster | slower with many of them |
| Shared by app and extension | a copy in each | one copy |

SPM chooses static unless the package asks for dynamic. A *framework* is a folder that bundles a library with its headers and resources. It can hold either kind.

**XCFramework** packs builds for several platforms, such as device and simulator, into one bundle. It is the format for sharing closed-source binaries.

**Before adding a dependency** ask: could I write the part I need in an afternoon? Is it maintained? What is its licence? Does it include a privacy manifest, if Apple requires one? How would I remove it?

## Common mistakes

- Depending on `branch: "main"`, so builds change without warning.
- The same static library linked into two dynamic frameworks: duplicate classes and odd bugs.
- Using a library's types all over the app. Wrap it, so that replacing it touches one file.

## Practice

1. Create a local package: `mkdir Formatting && cd Formatting && swift package init --type library`. Add a function that formats cents as a price, with a test.
2. Drag the folder into an app project, add the library to the target and use it. Edit both without leaving Xcode.
3. Add a remote package, `https://github.com/apple/swift-collections`, up to next major. Use `OrderedDictionary`. Find the pinned version in `Package.resolved`.
4. Mark the library `type: .dynamic`, build, and look inside the `.app` for a `Frameworks` folder. Switch back and compare.

**Stretch:** archive a framework target for device and simulator, then join them with `xcodebuild -create-xcframework`. It needs *Build Libraries for Distribution* turned on.
