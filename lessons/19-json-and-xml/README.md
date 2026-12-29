# 19 · JSON and XML

**Roadmap:** JSON / XML, Parsing, Serializing

**Goal:** decode the untidy JSON that real servers send, without weakening your own types.

## Quick check

1. What happens when a key is missing for a non-optional property? For an optional one?
2. When do you need `CodingKeys`?
3. Why keep separate types for the server's format and your app's model?
4. How do you find out *which* field failed to decode?

## Refresher

`Codable` is `Encodable & Decodable`. The compiler writes the code if every property is `Codable` too.

```swift
let decoder = JSONDecoder()
decoder.keyDecodingStrategy = .convertFromSnakeCase   // first_name -> firstName
decoder.dateDecodingStrategy = .iso8601
let user = try decoder.decode(User.self, from: data)
```

- **Rename keys** with `enum CodingKeys: String, CodingKey { case id = "user_id" }`.
- **Default values** need a custom `init(from:)` with `decodeIfPresent(...) ?? fallback`. A default on the property is not used when the key is missing.
- **Nested objects** use `nestedContainer(keyedBy:forKey:)`, or simply mirror the nesting with small private structs.
- **Unknown enum values**: decode the string, then map anything new to `.unknown`. Otherwise tomorrow's server breaks today's app.

**One type or two?** If the JSON matches your model, one is enough. If not, decode a "DTO" that mirrors the server and convert it. Server oddities then stay in one place.

**Good errors.** `DecodingError` includes a `codingPath`. Log the whole `error`, not `localizedDescription`, which only says the data "isn't in the correct format".

**XML** has no `Codable` support in Foundation. `XMLParser` walks the document and calls its delegate for each start tag, text and end tag. You collect the pieces yourself. Text may arrive in several parts, so append it.

## Common mistakes

- Making every property optional to stop decoding errors. The problem moves to every screen.
- One bad element failing an entire list.
- `.iso8601` with fractional seconds. The standard strategy may reject `12:00:00.123Z`, so test with real server data.

## Practice

Work in `Practice/Feed.swift`, then run `swift test`. The JSON is in the tests.

**Stretch:** log which elements were skipped and why, instead of dropping them silently.
