# Answers

1. `try` passes the error on. `try?` turns it into `nil`. `try!` crashes.
2. When there is only one obvious reason for having no value, such as `Int("abc")` or `array.first`.
3. When the outcome must be stored or handed to a completion handler. `async` functions can simply throw.
4. When the failure can only come from a bug in the calling code, so there is nothing sensible to recover from.

**Stretch:** `catch` knows the error is an `AgeError`, so you can pass it to `message(for:)` without casting.
