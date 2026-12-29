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
    /// Why does that difference matter?
    public func load() throws -> [Note] {
        // TODO
        []
    }

    /// Creates missing folders and writes atomically.
    public func save(_ notes: [Note]) throws {
        // TODO
    }
}

// 2. Typed settings on top of UserDefaults.
public final class Settings {
    private let defaults: UserDefaults
    public init(defaults: UserDefaults) { self.defaults = defaults }

    /// 16 until the user has chosen a size. Values are kept between 10 and 40.
    public var fontSize: Int {
        get {
            // TODO: what does integer(forKey:) return for a missing key?
            0
        }
        set {
            // TODO
        }
    }
}

// 3. Which store would you pick? Fill in the switch.
public enum Store: Equatable { case userDefaults, keychain, cachesFile, documentsFile, database }

public enum Item: CaseIterable {
    case refreshToken, darkModeSetting, downloadedThumbnail, tenThousandMessages, drawingMadeByUser
}

public func bestStore(for item: Item) -> Store? {
    // TODO: no `default`
    nil
}
