# 26 · Apple frameworks tour

**Roadmap:** Common Services, Frameworks: ARKit, HealthKit, GameKit, MapKit, Core ML

**Goal:** know what each framework offers and what it demands before you promise a feature.

## Quick check

1. Which of these need a capability, and which need a usage description?
2. Why can't your app tell that a user denied *reading* health data?
3. Does Core ML send data to a server?
4. Which of these can you test in the simulator?

## Refresher

| Framework | Gives you | Needs | Remember |
|---|---|---|---|
| **MapKit** | maps, search, directions | location permission only for the user's position | SwiftUI `Map` covers most needs |
| **HealthKit** | read and write health data | capability, usage descriptions, permission per data type | a denied read looks like "no data", on purpose |
| **Core ML** | run trained models on the device | a `.mlmodel` or `.mlpackage` file | works offline. Vision and Natural Language offer ready-made tasks |
| **ARKit** | motion and world tracking | camera permission, a real device | tracks only. RealityKit does the drawing |
| **GameKit** | Game Center: leaderboards, achievements, matches | capability, set-up in App Store Connect | not a game engine. That is SpriteKit |

```swift
Map(initialPosition: .automatic) {
    Marker("Office", coordinate: office)
}
```

**The same routine every time**

1. Is it available on this device? (`HKHealthStore.isHealthDataAvailable()`, `ARWorldTrackingConfiguration.isSupported`)
2. Add the capability and the `Info.plist` texts.
3. Ask at the moment the user needs the feature, and explain why.
4. Design the "no" case first. The app must stay useful.

## Common mistakes

- Asking for every permission at first launch.
- Vague usage texts such as "Needs location". App Review rejects them.
- Loading a Core ML model on the main thread, or again for each prediction.

## Practice

Pick **two**. Keep each to one screen, and handle "denied" and "not available".

1. **MapKit:** search for "coffee" around a fixed coordinate with `MKLocalSearch`, and show markers. Tapping one shows its name.
2. **Core ML / Vision:** classify a photo from the library with Vision's `ClassifyImageRequest` (iOS 18) and show the top three labels. No model file needed.
3. **HealthKit:** show today's step count. Add sample data in the simulator's Health app.
4. **ARKit** (real device): place a box on a table using RealityKit.
5. **GameKit:** sign the player in and show the Game Center access point.

For each, write three lines: what surprised you, what the framework demanded, when you would use it.
