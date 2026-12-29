import Foundation

// 1. Make this safe to use from many threads, with a private serial queue.
//    @unchecked Sendable means: "compiler, trust me". Now you have to earn it.
public final class SafeCounter: @unchecked Sendable {
    private var count = 0
    private let queue = DispatchQueue(label: "SafeCounter")
    public init() {}

    public var value: Int {
        queue.sync { count }
    }

    public func increment() {
        queue.sync { count += 1 }
    }
}

public typealias Loader = @Sendable (_ id: Int, _ completion: @escaping @Sendable (String) -> Void) -> Void

// 2. Start all loads at once. When every one is finished, call `completion` once,
//    with the results in the same order as `ids`. Loads finish in any order, on any thread.
public func loadAll(ids: [Int], using load: Loader, completion: @escaping @Sendable ([String]) -> Void) {
    let group = DispatchGroup()
    let results = ResultStore()
    for (index, id) in ids.enumerated() {
        group.enter()
        load(id) { text in
            results.set(text, at: index)
            group.leave()
        }
    }
    group.notify(queue: .global()) {
        completion(results.inOrder())
    }
}

/// Collects results from any thread and remembers which position each belongs to.
private final class ResultStore: @unchecked Sendable {
    private var texts: [Int: String] = [:]
    private let queue = DispatchQueue(label: "ResultStore")

    func set(_ text: String, at index: Int) {
        queue.sync { texts[index] = text }
    }

    func inOrder() -> [String] {
        queue.sync { texts.sorted { $0.key < $1.key }.map(\.value) }
    }
}

// 3. Run `download` and `readCache` at the same time, then `merge` after both are finished.
//    Return the queue, so the caller can wait or cancel.
public func runPipeline(
    download: @escaping @Sendable () -> Void,
    readCache: @escaping @Sendable () -> Void,
    merge: @escaping @Sendable () -> Void
) -> OperationQueue {
    let queue = OperationQueue()
    let downloadOperation = BlockOperation(block: download)
    let cacheOperation = BlockOperation(block: readCache)
    let mergeOperation = BlockOperation(block: merge)
    mergeOperation.addDependency(downloadOperation)
    mergeOperation.addDependency(cacheOperation)
    queue.addOperations([downloadOperation, cacheOperation, mergeOperation], waitUntilFinished: false)
    return queue
}
