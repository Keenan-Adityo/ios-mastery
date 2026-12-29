# Answers

**Quick check**

1. Capability: HealthKit, GameKit (Game Center). Usage description: HealthKit, ARKit (camera), and MapKit only if you use the user's location. Core ML needs neither.
2. For privacy: a denial could itself reveal something about the user's health. You only get your own data or an empty result.
3. No, predictions run on the device.
4. MapKit, HealthKit (with data you enter) and most of Core ML. ARKit tracking needs a real device.

**Practice 1: the search**

```swift
func coffee(around center: CLLocationCoordinate2D) async throws -> [MKMapItem] {
    let request = MKLocalSearch.Request()
    request.naturalLanguageQuery = "coffee"
    request.region = MKCoordinateRegion(center: center, latitudinalMeters: 2_000, longitudinalMeters: 2_000)
    return try await MKLocalSearch(request: request).start().mapItems
}
```

**Practice 2: the classification**

```swift
func topLabels(for imageData: Data) async throws -> [String] {
    let observations = try await ClassifyImageRequest().perform(on: imageData)
    return observations.sorted { $0.confidence > $1.confidence }.prefix(3).map(\.identifier)
}
```

**Practice 3: the query**

```swift
let start = Calendar.current.startOfDay(for: .now)
let today = HKSamplePredicate.quantitySample(
    type: HKQuantityType(.stepCount),
    predicate: HKQuery.predicateForSamples(withStart: start, end: nil)
)
// The statistics query removes duplicates between iPhone and Watch. Adding samples yourself doesn't.
let query = HKStatisticsQueryDescriptor(predicate: today, options: .cumulativeSum)
let steps = try await query.result(for: store)?.sumQuantity()?.doubleValue(for: .count())
```
