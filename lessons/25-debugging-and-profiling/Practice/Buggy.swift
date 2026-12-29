// Each part has one bug. Find it with the debugger first.

// 1. Splits items into pages of `size`.
public func pages(of items: [Int], size: Int) -> [[Int]] {
    var result: [[Int]] = []
    var start = 0
    while start + size <= items.count {
        result.append(Array(items[start..<start + size]))
        start += size
    }
    return result
}

// 2. Finds the position of `target` in a sorted array.
public func binarySearch(_ items: [Int], for target: Int) -> Int? {
    var low = 0
    var high = items.count - 1
    while low < high {
        let middle = low + (high - low) / 2
        if items[middle] == target { return middle }
        if items[middle] < target {
            low = middle + 1
        } else {
            high = middle - 1
        }
    }
    return nil
}

// 3. Every new player starts with the default settings.
public final class PlayerSettings {
    public var volume: Int
    public init(volume: Int) { self.volume = volume }
}

public struct Player {
    nonisolated(unsafe) private static let defaults = PlayerSettings(volume: 5)
    public let settings: PlayerSettings

    public init() {
        settings = Player.defaults
    }
}
