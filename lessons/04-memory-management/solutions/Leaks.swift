// 1. Two objects that know each other.
public final class Folder {
    public private(set) var files: [File] = []
    public init() {}
    public func add(_ file: File) {
        files.append(file)
        file.folder = self
    }
}

public final class File {
    public let name: String
    public weak var folder: Folder?
    public init(name: String) { self.name = name }
}

// 2. An object that stores a closure which uses the object.
public final class Downloader {
    public var onFinish: ((String) -> Void)?
    public init() {}
    public func finish(with text: String) { onFinish?(text) }
}

public final class ProfileScreen {
    public let downloader = Downloader()
    public private(set) var title = ""
    public init() {
        downloader.onFinish = { [weak self] text in
            self?.title = text
        }
    }
}

// 3. A method passed as a closure. Where is self here?
public final class Ticker {
    public var onTick: (() -> Void)?
    public init() {}
    public func tick() { onTick?() }
}

public final class Clock {
    public let ticker = Ticker()
    public private(set) var seconds = 0
    public init() {
        // Passing `advance` directly captures self strongly, without showing it.
        ticker.onTick = { [weak self] in self?.advance() }
    }
    private func advance() { seconds += 1 }
}

// 4. Not a leak, but a capture question.
//    This should return closures that give 0, 1, 2. What does it do now, and why?
public func makeCounters() -> [() -> Int] {
    var closures: [() -> Int] = []
    var index = 0
    while index < 3 {
        closures.append { [index] in index }
        index += 1
    }
    return closures
}
