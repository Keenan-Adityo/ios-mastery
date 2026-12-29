import Foundation
import Practice
import Testing

private let baseURL = URL(string: "https://api.example.com/v1")!

private actor Recorder {
    private(set) var request: URLRequest?
    func record(_ request: URLRequest) { self.request = request }
}

private func client(status: Int = 200, body: String = "[]", recorder: Recorder = Recorder()) -> APIClient {
    APIClient(baseURL: baseURL, token: "secret") { request in
        await recorder.record(request)
        let response = HTTPURLResponse(url: request.url!, statusCode: status, httpVersion: nil, headerFields: nil)!
        return (Data(body.utf8), response)
    }
}

@Test func buildsAndDecodesSearch() async throws {
    let recorder = Recorder()
    let todos = try await client(body: #"[{"id":1,"title":"Tea"}]"#, recorder: recorder).todos(matching: "tea & milk")
    #expect(todos == [Todo(id: 1, title: "Tea")])
    let request = await recorder.request
    #expect(request?.url?.absoluteString == "https://api.example.com/v1/todos?search=tea%20%26%20milk")
    #expect(request?.value(forHTTPHeaderField: "Authorization") == "Bearer secret")
}

@Test func postsJSON() async throws {
    let recorder = Recorder()
    let todo = Todo(id: 5, title: "New")
    let created = try await client(status: 201, body: #"{"id":6,"title":"New"}"#, recorder: recorder).create(todo)
    #expect(created.id == 6)
    let request = try #require(await recorder.request)
    #expect(request.httpMethod == "POST")
    #expect(request.value(forHTTPHeaderField: "Content-Type") == "application/json")
    #expect(try JSONDecoder().decode(Todo.self, from: #require(request.httpBody)) == todo)
}

@Test(arguments: [(401, APIError.unauthorized), (404, .notFound), (503, .server(status: 503))])
func mapsStatus(status: Int, expected: APIError) async {
    await #expect(throws: expected) { try await client(status: status).todos(matching: "x") }
}

@Test func reportsBadBody() async {
    await #expect(throws: APIError.invalidResponse) {
        try await client(body: "<html>").todos(matching: "x")
    }
}

@Test func reportsOffline() async {
    let offline = APIClient(baseURL: baseURL, token: "") { _ in throw URLError(.notConnectedToInternet) }
    await #expect(throws: APIError.offline) { try await offline.todos(matching: "x") }
}

@Test func leavesOtherErrorsAlone() async {
    let cancelled = APIClient(baseURL: baseURL, token: "") { _ in throw URLError(.cancelled) }
    await #expect(throws: URLError.self) { try await cancelled.todos(matching: "x") }
}
