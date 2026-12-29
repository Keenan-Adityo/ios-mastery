# Answers

**Quick check**

1. UIKit is in Cocoa Touch. Foundation is in Core Services.
2. Higher layers do more for you: accessibility, energy use, future OS changes. Go lower only for control you really need.
3. Core Graphics *draws* content into a bitmap. Core Animation *composites and moves* layers that are already drawn.
4. No. Each app is sandboxed. Sharing goes through app groups, share sheets or the document picker.

**Practice 1:** (a) Core Image, (b) Security/Keychain, (c) AVFoundation, (d) Core Graphics, or SwiftUI `Canvas`/`Path`, (e) Foundation, (f) MapKit, (g) Core Audio, or AVAudioEngine first.

**Practice 2:** typically launch gives `active`. The app switcher gives `inactive`. Going home gives `background`. Returning passes through `inactive` to `active`. `onChange` doesn't report the starting value unless you pass `initial: true`.
