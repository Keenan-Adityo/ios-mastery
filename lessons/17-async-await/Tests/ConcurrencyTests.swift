import Foundation
import Practice
import Testing

private actor Tracker {
    private(set) var calls = 0
    private(set) var mostAtOnce = 0
    private var running = 0

    func run(_ id: Int) async throws -> String {
        calls += 1
        running += 1
        mostAtOnce = max(mostAtOnce, running)
        defer { running -= 1 }
        try await Task.sleep(for: .milliseconds(50))
        return "item \(id)"
    }
}

@Test func fetchesInParallelAndInOrder() async throws {
    let tracker = Tracker()
    let results = try await fetchAll([3, 1, 2]) { id in
        // Later ids finish first.
        try await Task.sleep(for: .milliseconds(id * 10))
        return try await tracker.run(id)
    }
    #expect(results == ["item 3", "item 1", "item 2"])
    #expect(await tracker.mostAtOnce > 1)
}

@Test func cacheSharesOneFetch() async throws {
    let tracker = Tracker()
    let cache = Cache { try await tracker.run($0) }
    try await withThrowingTaskGroup(of: String.self) { group in
        for _ in 1...20 { group.addTask { try await cache.value(for: 7) } }
        for try await value in group { #expect(value == "item 7") }
    }
    #expect(await tracker.calls == 1)
}

private actor FailsOnce {
    private var hasFailed = false
    func run() throws -> String {
        guard hasFailed else {
            hasFailed = true
            throw URLError(.timedOut)
        }
        return "ok"
    }
}

@Test func cacheForgetsFailures() async throws {
    let source = FailsOnce()
    let cache = Cache { _ in try await source.run() }
    await #expect(throws: URLError.self) { try await cache.value(for: 1) }
    #expect(try await cache.value(for: 1) == "ok")
}

@Test func returnsFastWork() async throws {
    #expect(try await withTimeout(.seconds(5)) { "done" } == "done")
}

@Test func timesOut() async {
    await #expect(throws: TimeoutError.self) {
        try await withTimeout(.milliseconds(20)) {
            try await Task.sleep(for: .seconds(1))
        }
    }
}
