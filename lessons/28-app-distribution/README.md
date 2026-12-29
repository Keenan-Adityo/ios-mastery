# 28 · App distribution

**Roadmap:** App Distribution, TestFlight, App Store Distribution, App Store Optimization (ASO)

**Goal:** know every step between "it works on my phone" and "it is in the store".

## Quick check

1. What is the difference between internal and external TestFlight testers?
2. What is the difference between the version and the build number?
3. How do you limit the damage of a bad release?
4. Which parts of a store listing can change without a new version?

## Refresher

**The path**

1. Join the Apple Developer Program (paid, yearly).
2. Register a bundle identifier and create the app in App Store Connect.
3. Raise the build number, then Product ▸ Archive with a Release build.
4. Upload from the Organizer, or with fastlane.
5. Test with TestFlight.
6. Fill in the listing, privacy answers and age rating. Submit for review.
7. Release by hand, automatically, or in phases.

> Since 28 April 2026, uploads must be built with Xcode 26 or later and an iOS 26 SDK or later. This is about the SDK you build with, not the oldest iOS you support. Apple usually raises it every spring, so check *Upcoming Requirements* on developer.apple.com.

**TestFlight.** Up to 100 internal testers from your team get builds without review. Up to 10,000 external testers can join by email or public link, after a beta review. Builds expire after 90 days.

**Common reasons for rejection:** crashes, placeholder content, no demo account for the reviewer, vague permission texts, digital goods sold without In-App Purchase where it is required, no way to delete an account that can be created in the app.

**Privacy.** The privacy "nutrition label" must match what the app *and its SDKs* do. Certain APIs, such as `UserDefaults`, need a declared reason in `PrivacyInfo.xcprivacy`. Tracking across other companies' apps needs App Tracking Transparency.

**Phased release** reaches 1, 2, 5, 10, 20, 50 and 100 percent over seven days, for automatic updates. You can pause it. You can't go back to an old version, only ship a new one. A feature flag on your server is the faster off switch.

**ASO** makes the app findable and convincing: name (30 characters), subtitle (30), keyword field (100 in total), icon, first screenshots, ratings. Don't repeat words across name, subtitle and keywords. Ask for a rating after a success, using `requestReview`. Test icons and screenshots with Product Page Optimization.

## Common mistakes

- Testing only Debug builds. Release optimisation can reveal other bugs.
- Submitting for the first time on the day of the deadline.
- Forgetting to upload with a higher build number.

## Practice

1. Archive any app from these lessons and choose *Validate App* or *Distribute App*. Without a paid account, stop at the archive and explore it in the Organizer.
2. Write a full listing for the shopping list app from lesson 10: name, subtitle, keywords, the first three screenshots as captions, and the description's first sentence.
3. Fill in the privacy questions for it on paper. What changes if you add an analytics SDK?
4. Write a release checklist of at most ten lines that you would really use.

**Stretch:** compare three competing apps in the store. What do their first screenshots promise?
