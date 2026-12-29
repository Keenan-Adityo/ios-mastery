# 02 · Objective-C and Swift interop

**Roadmap:** Objective-C, Objective-C Basics, Interoperability with Swift

**Goal:** read Objective-C comfortably and call it from Swift, because older apps still contain a lot of it.

## Quick check

1. What happens when you send a message to `nil`?
2. What do the `.h` and `.m` files each contain?
3. What Swift type does an Objective-C `NSString *` become without nullability annotations?
4. What is the bridging header for, and what is `ModuleName-Swift.h` for?

## Refresher

**Messages, not calls.** `[list addObject:item]` sends a message that is looked up at runtime. That dynamic lookup makes features such as KVO and selectors possible.

```objc
@interface Person : NSObject                      // .h: what others can see
@property (nonatomic, copy) NSString *name;
- (NSString *)greetingFor:(NSString *)other;
@end

@implementation Person                            // .m: how it works
- (NSString *)greetingFor:(NSString *)other {
    return [NSString stringWithFormat:@"Hi %@, I'm %@", other, self.name];
}
@end
```

**Property attributes** state ownership: `strong` keeps the object alive, `weak` doesn't and becomes `nil`, `copy` protects you from someone passing a mutable string, and `assign` is for plain numbers.

**Interop**

| Direction | In an app target | Notes |
|---|---|---|
| Objective-C → Swift | import the header in `App-Bridging-Header.h` | `nullable` becomes `?`, `nonnull` becomes non-optional |
| Swift → Objective-C | `#import "App-Swift.h"` in the `.m` | needs `@objc`, usually on an `NSObject` subclass |

A method ending in `error:(NSError **)error` becomes a `throws` method in Swift. Swift-only features, such as structs and enums with associated values, are not visible to Objective-C.

## Common mistakes

- Leaving out nullability. Swift then sees `String!`, which crashes if it is `nil`.
- Comparing strings with `==`. That compares pointers, so use `isEqualToString:`.
- Checking `error` to detect failure. Check the return value (`nil` or `NO`) first.

## Practice

Read `Practice/include/TemperatureLog.h`, then implement `Practice/TemperatureLog.m`. The tests are in Swift, so you will also see how the API is imported.

```sh
swift test
```

**Stretch:** in `Tests/`, find where `NSError **` turned into `try`, and where `NS_SWIFT_NAME` changed a name.
