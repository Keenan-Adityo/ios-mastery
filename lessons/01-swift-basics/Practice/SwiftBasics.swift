import Foundation
// 1. Join the non-empty parts with a space. Return "Anonymous" if nothing is left.
public func displayName(first: String?, last: String?) -> String {
    let parts = [first, last].compactMap { $0 }.filter { !$0.isEmpty }
    return parts.isEmpty ? "Anonymous" : parts.joined(separator: " ")
}

// 2. Compute the area. Don't use `default`.
public enum Shape: Equatable {
    case circle(radius: Double)
    case rectangle(width: Double, height: Double)
    case square(side: Double)

    public var area: Double {
        switch self {
        case .circle(let radius):
            return Double.pi * radius * radius
        case .rectangle(let width, let height):
            return width * height
        case .square(let side):
            return side * side
        }
    }
}

// 3. Return a copy of the playlist with the song added, unless it is already there.
//    The original must not change.
public struct Playlist: Equatable {
    public var songs: [String]
    public init(songs: [String]) { self.songs = songs }

    public func adding(_ song: String) -> Playlist {
        guard !songs.contains(song) else {
            return self
        }
        var newSongs = songs
        newSongs.append(song)
        return Playlist(songs: newSongs)
    }
}

// 4. Return the element that appears most often, or nil for an empty sequence.
public func mostCommon<S: Sequence>(in items: S) -> S.Element? where S.Element: Hashable {
    var counts: [S.Element: Int] = [:]
    for item in items {
        counts[item, default: 0] += 1
    }
    return counts.max(by: { $0.value < $1.value })?.key
}

// 5. Parse lines like "host = example.com" into a dictionary.
//    Trim spaces, and skip blank lines, lines starting with "#", and lines without "=".
//    A value may itself contain "=".
public func parseConfig(_ text: String) -> [String: String] {
    var result: [String: String] = [:]
    for line in text.split(separator: "\n") {
        let line = line.trimmingCharacters(in: .whitespaces)
        guard !line.hasPrefix("#") else { continue }
        // maxSplits keeps any later "=" inside the value.
        let parts = line.split(separator: "=", maxSplits: 1)
        guard parts.count == 2 else { continue }
        result[parts[0].trimmingCharacters(in: .whitespaces)] = parts[1].trimmingCharacters(in: .whitespaces)
    }
    return result
}
