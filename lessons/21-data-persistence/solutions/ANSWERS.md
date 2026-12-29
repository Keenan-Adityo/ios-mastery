# Answers

1. In the Keychain, which is encrypted and access-controlled. `UserDefaults` is a plain property list that ends up in backups.
2. Caches (and the temporary folder).
3. Only on the queue of the context it belongs to. Use `perform`, and pass object ids between contexts.
4. No. It manages an object graph. SQLite is one of the places it can store it.
