import Practice
import Testing

private struct Offline: Error {}

private struct FakeRepository: TodoRepository {
    var todos: [Todo] = [Todo(id: 1, title: "Read"), Todo(id: 2, title: "Run", isDone: true)]
    var loadFails = false
    var saveFails = false

    func load() async throws -> [Todo] {
        if loadFails { throw Offline() }
        return todos
    }

    func save(_ todo: Todo) async throws {
        if saveFails { throw Offline() }
    }
}

@MainActor
struct TodosViewModelTests {
    @Test func loads() async {
        let model = TodosViewModel(repository: FakeRepository())
        #expect(model.summary == "")
        await model.load()
        #expect(model.state == .loaded(FakeRepository().todos))
        #expect(model.summary == "1 of 2 done")
    }

    @Test func showsLoadFailure() async {
        let model = TodosViewModel(repository: FakeRepository(loadFails: true))
        await model.load()
        #expect(model.state == .failed(message: "Could not load your to-dos."))
    }

    @Test func toggles() async {
        let model = TodosViewModel(repository: FakeRepository())
        await model.load()
        await model.toggle(id: 1)
        #expect(model.summary == "2 of 2 done")
        #expect(model.saveError == nil)
    }

    @Test func undoesFailedToggle() async {
        let model = TodosViewModel(repository: FakeRepository(saveFails: true))
        await model.load()
        await model.toggle(id: 1)
        #expect(model.summary == "1 of 2 done")
        #expect(model.saveError == "Could not save.")
    }
}
