# 06 · iOS architecture

**Roadmap:** iOS Architecture: Core OS, Core Services, Media (Core Graphics, Core Animation, AVFoundation, Core Image, Core Audio, Metal), Cocoa Touch

**Goal:** know which layer a problem belongs to, so you reach for the right framework.

## Quick check

1. Which layer does UIKit belong to? And Foundation?
2. Why start from the highest layer that does the job?
3. What is the difference between Core Graphics and Core Animation?
4. Can your app read another app's files? Why not?

## Refresher

| Layer | Job | Examples |
|---|---|---|
| Cocoa Touch | what the user sees and touches | UIKit, SwiftUI, notifications |
| Media | graphics, audio, video | the frameworks below |
| Core Services | data and system services | Foundation, Core Data, Core Location, CloudKit |
| Core OS | the kernel, security, hardware access | Security (Keychain), Accelerate, Core Bluetooth |

This four-layer picture is a teaching model from Apple's older documentation. SwiftUI doesn't fit it neatly, but it still helps you place a framework.

**The media frameworks**

| Framework | Use it to |
|---|---|
| Core Graphics | draw 2D shapes, text and PDFs on the CPU |
| Core Animation | move and composite layers on the GPU |
| AVFoundation | play, record and edit audio and video, use the camera |
| Core Image | filter and analyse images |
| Core Audio | low-level, low-latency sound |
| Metal | program the GPU directly |

**Sandbox.** Each app has its own container and can't see others. Access to the camera, location or photos needs the user's permission and a usage description in `Info.plist`. Leave the description out and the app crashes when it asks.

**App life cycle.** An app has one process and one or more *scenes* (windows). `UISceneDelegate`, or `scenePhase` in SwiftUI, reports active, inactive and background. An app in the background is soon suspended and may be ended without notice, so save when you *enter* the background.

> **iOS 27:** apps built with the iOS 27 SDK must use the scene-based life cycle or they fail to launch. Older projects with only an `AppDelegate` need migrating. See Apple's technote TN3187.

## Common mistakes

- Dropping to Core Audio or Metal when AVFoundation or Core Image already does it.
- Saving in `applicationWillTerminate`. It is often never called.

## Practice

1. Without looking above, name a framework for each: (a) blur a photo, (b) store a login token, (c) play a podcast, (d) draw a custom chart axis, (e) decode JSON, (f) show a map, (g) mix 20 sounds with minimal delay.
2. Create a new SwiftUI app in Xcode. Read `@Environment(\.scenePhase)` and print each change with `.onChange(of:)`. Predict the output first, then: launch, open the app switcher, go home, return.
3. In the same app, find the container path with `print(URL.documentsDirectory)` and open it in Finder (simulator only).

**Stretch:** pick an app on your phone and list the frameworks you think it uses, by layer.
