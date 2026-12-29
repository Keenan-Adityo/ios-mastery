# Answers

1. No. It throws only when there is no response at all. Check `statusCode`.
2. GET, PUT, DELETE and HEAD. Repeating them has the same effect as doing them once, so a retry is safe. POST is not.
3. Plain HTTP and weak TLS, unless you add an exception in `Info.plist`.
4. In an `errors` array in the body, often with status 200. Check both.
