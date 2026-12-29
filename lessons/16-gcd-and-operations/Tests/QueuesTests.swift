import Foundation
import Practice
import Testing

@Test func counterIsSafe() {
    let counter = SafeCounter()
    DispatchQueue.concurrentPerform(iterations: 10_000) { _ in counter.increment() }
    #expect(counter.value == 10_000)
}

@Test func loadsInOrder() async {
    let results = await withCheckedContinuation { continuation in
        loadAll(ids: [3, 1, 2], using: { id, completion in
            // The first id finishes last.
            DispatchQueue.global().asyncAfter(deadline: .now() + .milliseconds(id * 20)) {
                completion("item \(id)")
            }
        }, completion: { continuation.resume(returning: $0) })
    }
    #expect(results == ["item 3", "item 1", "item 2"])
}

@Test func loadsNothing() async {
    let results = await withCheckedContinuation { continuation in
        loadAll(ids: [], using: { _, _ in }, completion: { continuation.resume(returning: $0) })
    }
    #expect(results.isEmpty)
}

private final class Log: @unchecked Sendable {
    private let lock = NSLock()
    private var entries: [String] = []
    func add(_ entry: String) { lock.withLock { entries.append(entry) } }
    var all: [String] { lock.withLock { entries } }
}

@Test func mergeRunsLast() {
    let log = Log()
    let queue = runPipeline(
        download: {
            Thread.sleep(forTimeInterval: 0.05)
            log.add("download")
        },
        readCache: { log.add("cache") },
        merge: { log.add("merge") }
    )
    queue.waitUntilAllOperationsAreFinished()
    #expect(log.all.count == 3)
    #expect(log.all.last == "merge")
}
