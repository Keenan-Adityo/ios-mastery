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
        guard case .loaded(let todos) = state else { return "" }
        return "\(todos.count(where: \.isDone)) of \(todos.count) done"
    }

    /// idle -> loading -> loaded, or failed with "Could not load your to-dos."
    public func load() async {
        state = .loading
        do {
            state = .loaded(try await repository.load())
        } catch {
            state = .failed(message: "Could not load your to-dos.")
        }
    }

    /// Update the screen first, then save.
    /// If saving fails, undo the change and set saveError to "Could not save."
    public func toggle(id: Todo.ID) async {
        saveError = nil
        guard let changed = flip(id) else { return }
        do {
            try await repository.save(changed)
        } catch {
            // Flip this one back instead of restoring an old copy of the whole list,
            // which would also undo changes made while we were waiting.
            flip(id)
            saveError = "Could not save."
        }
    }

    @discardableResult
    private func flip(_ id: Todo.ID) -> Todo? {
        guard case .loaded(var todos) = state,
              let index = todos.firstIndex(where: { $0.id == id }) else { return nil }
        todos[index].isDone.toggle()
        state = .loaded(todos)
        return todos[index]
    }
}
