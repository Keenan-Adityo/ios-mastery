# 20 · Networking

**Roadmap:** Networking, HTTP / HTTPS, REST, GraphQL, URLSession, Alamofire

**Goal:** write a small API client that handles failure properly and can be tested offline.

## Quick check

1. Does `URLSession` throw for a 404?
2. Which HTTP methods are idempotent, and why does that matter for retries?
3. What does App Transport Security block?
4. How does GraphQL usually report an error?

## Refresher

**HTTP** is a request (method, URL, headers, body) and a response (status, headers, body).

| Status | Meaning | Typical reaction |
|---|---|---|
| 2xx | success | decode |
| 401 | not signed in | refresh the token or sign in |
| 404 | not found | show an empty state |
| 429 | too many requests | wait, respect `Retry-After` |
| 5xx | server problem | retry later |

**HTTPS** adds encryption and proves who the server is. App Transport Security requires it by default.

**REST** has a URL per resource and uses methods as verbs: `GET /todos/1`, `POST /todos`, `DELETE /todos/1`. **GraphQL** has one endpoint, and the client asks for exactly the fields it needs. Errors usually come in an `errors` array, often with status 200.

```swift
let (data, response) = try await URLSession.shared.data(for: request)
guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
    throw APIError.badStatus
}
```

`URLSession` throws only when there is *no* response (offline, timeout). A 500 is a normal response to it, so check the status yourself.

**Build URLs with `URLComponents`** or `url.appending(queryItems:)`, so spaces and `&` in user input are escaped. One trap: `+` is left as it is, and many servers read it as a space.

**Alamofire** wraps `URLSession` with request adapters, retries, validation and upload helpers. Since `async`/`await`, many apps don't need it. It is still common in existing code: `AF.request(url).validate().serializingDecodable(T.self).value`.

## Common mistakes

- Retrying a `POST` automatically and creating two orders.
- Blocking the UI on a "is there a network?" check. Try the request and handle the failure.
- Logging headers that contain tokens.

## Practice

Work in `Practice/APIClient.swift`, then run `swift test`. The client gets its transport as a function, so the tests need no network.

**Stretch:** use it for real against `https://jsonplaceholder.typicode.com/todos?userId=1`, passing `URLSession.shared.data(for:)` as the transport.
