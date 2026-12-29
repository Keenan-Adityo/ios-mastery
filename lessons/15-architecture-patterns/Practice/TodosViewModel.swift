import Observation

public struct Todo: Equatable, Identifiable, Sendable {
    public let id: Int
    public var title: String
    public var isDone: Bool
    public init(id: Int, title: String, isDone: Bool = false) {
        self.id = id
        self.title = title
        self.isDone = isDone
    }
}

public protocol TodoRepository: Sendable {
    func load() async throws -> [Todo]
    func save(_ todo: Todo) async throws
}

@MainActor
@Observable
public final class TodosViewModel {
    public enum State: Equatable {
        case idle, loading
        case loaded([Todo])
        case failed(message: String)
    }

    public private(set) var state: State = .idle
    public private(set) var saveError: String?
    private let repository: any TodoRepository

    public init(repository: any TodoRepository) {
        self.repository = repository
    }

    /// "1 of 3 done", or "" when nothing is loaded.
    public var summary: String {
        // TODO 1
        ""
    }

    /// idle -> loading -> loaded, or failed with "Could not load your to-dos."
    public func load() async {
        // TODO 2
    }

    /// Update the screen first, then save.
    /// If saving fails, undo the change and set saveError to "Could not save."
    public func toggle(id: Todo.ID) async {
        // TODO 3: another change may have happened during the await. Undo only this to-do.
    }
}
