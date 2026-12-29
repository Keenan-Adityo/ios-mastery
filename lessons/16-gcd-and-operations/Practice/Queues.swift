import Foundation

// 1. Make this safe to use from many threads, with a private serial queue.
//    @unchecked Sendable means: "compiler, trust me". Now you have to earn it.
public final class SafeCounter: @unchecked Sendable {
    private var count = 0
    public init() {}

    public var value: Int {
        // TODO
        0
    }

    public func increment() {
        // TODO
    }
}

public typealias Loader = @Sendable (_ id: Int, _ completion: @escaping @Sendable (String) -> Void) -> Void

// 2. Start all loads at once. When every one is finished, call `completion` once,
//    with the results in the same order as `ids`. Loads finish in any order, on any thread.
public func loadAll(ids: [Int], using load: Loader, completion: @escaping @Sendable ([String]) -> Void) {
    // TODO: DispatchGroup, plus something that protects the results
    completion([])
}

// 3. Run `download` and `readCache` at the same time, then `merge` after both are finished.
//    Return the queue, so the caller can wait or cancel.
public func runPipeline(
    download: @escaping @Sendable () -> Void,
    readCache: @escaping @Sendable () -> Void,
    merge: @escaping @Sendable () -> Void
) -> OperationQueue {
    let queue = OperationQueue()
    // TODO: BlockOperation and addDependency
    return queue
}
