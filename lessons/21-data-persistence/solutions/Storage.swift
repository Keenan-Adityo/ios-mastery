import Foundation

public struct Note: Codable, Equatable, Sendable {
    public var title: String
    public init(title: String) { self.title = title }
}

// 1. Notes in a JSON file.
public struct NoteStore {
    private let fileURL: URL
    public init(fileURL: URL) { self.fileURL = fileURL }

    /// Returns [] when the file doesn't exist yet. Throws when it exists but can't be read.
    /// If a damaged file looked like "no notes", the next save would overwrite the user's data.
    public func load() throws -> [Note] {
        guard FileManager.default.fileExists(atPath: fileURL.path) else { return [] }
        return try JSONDecoder().decode([Note].self, from: Data(contentsOf: fileURL))
    }

    /// Creates missing folders and writes atomically.
    public func save(_ notes: [Note]) throws {
        try FileManager.default.createDirectory(
            at: fileURL.deletingLastPathComponent(),
            withIntermediateDirectories: true
        )
        try JSONEncoder().encode(notes).write(to: fileURL, options: .atomic)
    }
}

// 2. Typed settings on top of UserDefaults.
public final class Settings {
    private let defaults: UserDefaults
    public init(defaults: UserDefaults) { self.defaults = defaults }

    /// 16 until the user has chosen a size. Values are kept between 10 and 40.
    public var fontSize: Int {
        get {
            // integer(forKey:) gives 0 for a missing key, which looks like a real value.
            defaults.object(forKey: "fontSize") as? Int ?? 16
        }
        set {
            defaults.set(min(max(newValue, 10), 40), forKey: "fontSize")
        }
    }
}

// 3. Which store would you pick? Fill in the switch.
public enum Store: Equatable { case userDefaults, keychain, cachesFile, documentsFile, database }

public enum Item: CaseIterable {
    case refreshToken, darkModeSetting, downloadedThumbnail, tenThousandMessages, drawingMadeByUser
}

public func bestStore(for item: Item) -> Store? {
    switch item {
    case .refreshToken: .keychain
    case .darkModeSetting: .userDefaults
    case .downloadedThumbnail: .cachesFile
    case .tenThousandMessages: .database
    case .drawingMadeByUser: .documentsFile
    }
}
