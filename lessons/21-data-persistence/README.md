# 21 · Data persistence

**Roadmap:** Data Persistence, Core Data, User Defaults, Keychain, File System, SQLite

**Goal:** put each kind of data in the right place.

## Quick check

1. Where does a login token belong, and why not in `UserDefaults`?
2. Which folder is for files the system may delete?
3. On which thread or queue may you use an `NSManagedObject`?
4. Is Core Data a database?

## Refresher

| Store | For | Not for |
|---|---|---|
| `UserDefaults` | small settings | secrets, big data |
| Keychain | tokens, passwords | anything large |
| Files | documents, images, JSON | searching and relations |
| SwiftData / Core Data | object graphs, queries, change tracking | a handful of settings |
| SQLite (often through GRDB) | full control over SQL, big data sets | quick prototypes |

**Folders.** `URL.documentsDirectory`: the user's own files, backed up. `URL.applicationSupportDirectory`: your app's data, backed up, and you may have to create it. `URL.cachesDirectory`: can be downloaded again, and the system may delete it.

Write with `.atomic`, so a crash halfway can't leave half a file. Never store absolute paths: the container path can change. Store file names.

**Keychain** is a C API that works with dictionaries. The item survives deleting the app in practice, so clear old tokens on first launch.

```swift
let query: [String: Any] = [
    kSecClass as String: kSecClassGenericPassword,
    kSecAttrService as String: "com.example.app",
    kSecAttrAccount as String: "token",
    kSecValueData as String: Data(token.utf8),
    kSecAttrAccessible as String: kSecAttrAccessibleAfterFirstUnlock,
]
let status = SecItemAdd(query as CFDictionary, nil)   // errSecDuplicateItem -> SecItemUpdate
```

**Core Data** manages an object graph and usually saves it in SQLite. `viewContext` is for the UI. Heavy work goes in `performBackgroundTask`. Managed objects belong to their context's queue, so pass `NSManagedObjectID` between threads, not objects. Simple model changes migrate automatically.

**SwiftData** (iOS 17) is the Swift-first layer on the same storage engine: `@Model` classes, `@Query` in views. A good default for new SwiftUI apps. Core Data is still everywhere in existing ones.

## Common mistakes

- Reading a large file on the main thread at launch.
- Swallowing a decoding failure and then saving an empty list over the user's data.
- Shipping a model change without testing an update from the old version.

## Practice

Work in `Practice/Storage.swift`, then run `swift test`.

Then, in an app project:
1. Store a token in the Keychain with add, read, update and delete.
2. Build a small notes list with SwiftData (`@Model`, `@Query`). Build it again with Core Data. Note what SwiftData did for you.

**Stretch:** add a `version` field to the notes file and migrate an old file when loading.
