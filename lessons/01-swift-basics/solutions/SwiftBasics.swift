import Foundation

public func displayName(first: String?, last: String?) -> String {
    let parts = [first, last].compactMap { $0 }.filter { !$0.isEmpty }
    return parts.isEmpty ? "Anonymous" : parts.joined(separator: " ")
}

public enum Shape: Equatable {
    case circle(radius: Double)
    case rectangle(width: Double, height: Double)
    case square(side: Double)

    public var area: Double {
        switch self {
        case .circle(let radius): .pi * radius * radius
        case .rectangle(let width, let height): width * height
        case .square(let side): side * side
        }
    }
}

public struct Playlist: Equatable {
    public var songs: [String]
    public init(songs: [String]) { self.songs = songs }

    public func adding(_ song: String) -> Playlist {
        guard !songs.contains(song) else { return self }
        var copy = self
        copy.songs.append(song)
        return copy
    }
}

public func mostCommon<S: Sequence>(in items: S) -> S.Element? where S.Element: Hashable {
    var counts: [S.Element: Int] = [:]
    for item in items { counts[item, default: 0] += 1 }
    return counts.max { $0.value < $1.value }?.key
}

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
