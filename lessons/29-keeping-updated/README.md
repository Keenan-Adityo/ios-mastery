# 29 · Keeping up to date

**Roadmap:** Continuous Learning, Keeping Updated with WWDC, Latest Swift Version, Latest iOS SDK, New Feature Announcements

**Goal:** a small routine that keeps you current without chasing everything.

## Quick check

1. What is the difference between the Swift *compiler version* and the *language mode*?
2. What is the difference between the SDK version and the deployment target?
3. When do you need `if #available`?

## Refresher

**The yearly rhythm**

| When | What | Do |
|---|---|---|
| June | WWDC, first betas | watch the Platforms State of the Union, then the "What's new in…" sessions for what you use |
| Summer | betas | run your app on the beta and read the release notes |
| September | new iOS and Xcode | ship an update built with the new SDK |
| Spring | Apple raises the minimum SDK | check *Upcoming Requirements* |

**Good sources:** Apple's release notes, the *Updates* pages in Apple's documentation, swift.org/blog, Swift Evolution proposals, and one or two newsletters. Release notes are the most honest: they list known problems.

**Using new APIs safely**

```swift
if #available(iOS 26, *) {
    content.glassEffect()
} else {
    content.background(.regularMaterial)
}
```

`@available(iOS 26, *)` marks a whole type or function. The *SDK* decides what you can compile against. The *deployment target* decides the oldest system you run on. Some behaviour changes only when you build with a new SDK, so test after each Xcode upgrade.

**Where things stand (December 2026)**

- This repo was written with Xcode 27.3 and Swift 6.4.
- iOS 26 introduced the Liquid Glass design. Apps get it when built with that SDK.
- Apps built with the iOS 27 SDK must use the scene-based life cycle (lesson 06).
- Swift 6 language mode is opt-in per target, so you can move one module at a time.

## Common mistakes

- Adopting an API in June and supporting only the newest iOS in September. Check how many of your users have updated.
- Learning only from social media, where every new feature is "a game changer".

## Practice

1. Read the release notes for your Xcode version. Write down three changes that affect code in this repo.
2. Watch one WWDC session from the latest year. Summarise it in five sentences, without pausing to copy.
3. Pick one accepted Swift Evolution proposal. Explain the problem it solves, with your own example.
4. Take one finished lesson and use one newer API in it, behind `if #available`.
5. Put two yearly reminders in your calendar: WWDC week, and "check Upcoming Requirements" in February.

**Stretch:** write a short "what's new" lesson here in the same format. Teaching it is the best test of understanding.
