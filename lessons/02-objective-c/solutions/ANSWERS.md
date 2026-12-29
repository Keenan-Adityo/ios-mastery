# Answers

1. Nothing. It returns `nil`, `0` or `NO`. No crash, which is convenient but hides bugs.
2. `.h` holds the public interface. `.m` holds the implementation and private declarations.
3. `String!`, an implicitly unwrapped optional.
4. The bridging header exposes Objective-C to Swift. The generated `ModuleName-Swift.h` exposes `@objc` Swift to Objective-C.

**Stretch:** `initWithCSV:error:` is imported as `init(csv:) throws`. `NS_SWIFT_NAME` drops the `LM` prefix and turns `readingsAbove:` into `readings(above:)`.
