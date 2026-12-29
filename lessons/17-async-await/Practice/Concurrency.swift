import Foundation

public typealias Fetch = @Sendable (Int) async throws -> String

// 1. Fetch all ids in parallel and return the results in the order of `ids`.
public func fetchAll(_ ids: [Int], using fetch: @escaping Fetch) async throws -> [String] {
    // TODO: this version is correct but slow. Use a task group.
    var results: [String] = []
    for id in ids {
        results.append(try await fetch(id))
    }
    return results
}

// 2. A cache that never fetches the same id twice, even when many callers ask at the same time.
//    A failed fetch must not be remembered.
public actor Cache {
    private let fetch: Fetch
    public init(fetch: @escaping Fetch) { self.fetch = fetch }

    public func value(for id: Int) async throws -> String {
        // TODO: think about reentrancy. What could you store instead of the finished value?
        try await fetch(id)
    }
}

public struct TimeoutError: Error {
    public init() {}
}

// 3. Return the result of `work`, or throw TimeoutError if it takes longer than `limit`.
//    The slower one must be cancelled.
public func withTimeout<T: Sendable>(
    _ limit: Duration,
    work: @escaping @Sendable () async throws -> T
) async throws -> T {
    // TODO: two child tasks, first one wins
    try await work()
}
