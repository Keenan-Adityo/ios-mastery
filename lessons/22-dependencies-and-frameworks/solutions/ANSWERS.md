# Answers

**Quick check**

1. So everyone, including CI, builds the exact same versions.
2. Static code is already inside the binary. A dynamic library must be found and loaded at launch.
3. One bundle that works for device and simulator (and other platforms), even when both use the same CPU architecture.
4. Any newer minor or patch version, but not the next major one.

**Practice 1**

```swift
import Foundation

public func price(cents: Int, currency: String = "USD", locale: Locale = .current) -> String {
    (Decimal(cents) / 100).formatted(.currency(code: currency).locale(locale))
}

@Test func formatsPrice() {
    #expect(price(cents: 1999, locale: Locale(identifier: "en_US")) == "$19.99")
}
```

The locale is a parameter so the test doesn't depend on the machine's settings.

**Stretch**

```sh
xcodebuild archive -scheme Kit -destination "generic/platform=iOS" \
  -archivePath build/ios SKIP_INSTALL=NO BUILD_LIBRARY_FOR_DISTRIBUTION=YES
xcodebuild archive -scheme Kit -destination "generic/platform=iOS Simulator" \
  -archivePath build/sim SKIP_INSTALL=NO BUILD_LIBRARY_FOR_DISTRIBUTION=YES
xcodebuild -create-xcframework \
  -framework build/ios.xcarchive/Products/Library/Frameworks/Kit.framework \
  -framework build/sim.xcarchive/Products/Library/Frameworks/Kit.framework \
  -output Kit.xcframework
```
