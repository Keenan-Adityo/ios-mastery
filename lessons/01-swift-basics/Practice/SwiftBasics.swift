// 1. Join the non-empty parts with a space. Return "Anonymous" if nothing is left.
public func displayName(first: String?, last: String?) -> String {
    // TODO
    ""
}

// 2. Compute the area. Don't use `default`.
public enum Shape: Equatable {
    case circle(radius: Double)
    case rectangle(width: Double, height: Double)
    case square(side: Double)

    public var area: Double {
        // TODO
        0
    }
}

// 3. Return a copy of the playlist with the song added, unless it is already there.
//    The original must not change.
public struct Playlist: Equatable {
    public var songs: [String]
    public init(songs: [String]) { self.songs = songs }

    public func adding(_ song: String) -> Playlist {
        // TODO
        self
    }
}

// 4. Return the element that appears most often, or nil for an empty sequence.
public func mostCommon<S: Sequence>(in items: S) -> S.Element? where S.Element: Hashable {
    // TODO
    nil
}

// 5. Parse lines like "host = example.com" into a dictionary.
//    Trim spaces, and skip blank lines, lines starting with "#", and lines without "=".
//    A value may itself contain "=".
public func parseConfig(_ text: String) -> [String: String] {
    // TODO
    [:]
}
