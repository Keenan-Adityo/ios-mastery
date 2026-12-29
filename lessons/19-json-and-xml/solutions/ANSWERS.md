# Answers

1. Non-optional: decoding throws `keyNotFound`. Optional: the property is `nil`.
2. When JSON names differ from your property names in a way `convertFromSnakeCase` can't handle, or when you want to leave a property out.
3. So a server change or oddity is handled in one place, and the rest of the app works with clean types.
4. Print the `DecodingError` itself. Its context has the `codingPath` and a description.
