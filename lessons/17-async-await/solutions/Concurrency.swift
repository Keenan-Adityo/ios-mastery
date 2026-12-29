import Foundation

public typealias Fetch = @Sendable (Int) async throws -> String

// 1. Fetch all ids in parallel and return the results in the order of `ids`.
public func fetchAll(_ ids: [Int], using fetch: @escaping Fetch) async throws -> [String] {
    try await withThrowingTaskGroup(of: (Int, String).self) { group in
        for (index, id) in ids.enumerated() {
            group.addTask { (index, try await fetch(id)) }
        }
        // Children finish in any order, so each result carries its position.
        var results = [String](repeating: "", count: ids.count)
        for try await (index, text) in group {
            results[index] = text
        }
        return results
    }
}

// 2. A cache that never fetches the same id twice, even when many callers ask at the same time.
//    A failed fetch must not be remembered.
public actor Cache {
    private let fetch: Fetch
    private var tasks: [Int: Task<String, any Error>] = [:]
    public init(fetch: @escaping Fetch) { self.fetch = fetch }

    public func value(for id: Int) async throws -> String {
        if let task = tasks[id] { return try await task.value }

        // Store the task before the first await, so later callers find it and share it.
        let task = Task { [fetch] in try await fetch(id) }
        tasks[id] = task
        do {
            return try await task.value
        } catch {
            // Another caller may already have started a new attempt. Leave that one alone.
            if tasks[id] == task { tasks[id] = nil }
            throw error
        }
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
    try await withThrowingTaskGroup(of: T.self) { group in
        group.addTask { try await work() }
        group.addTask {
            try await Task.sleep(for: limit)
            throw TimeoutError()
        }
        defer { group.cancelAll() }
        guard let first = try await group.next() else { throw CancellationError() }
        return first
    }
}
