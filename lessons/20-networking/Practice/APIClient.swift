import Foundation

public struct Todo: Codable, Equatable, Sendable {
    public let id: Int
    public let title: String
    public init(id: Int, title: String) {
        self.id = id
        self.title = title
    }
}

public enum APIError: Error, Equatable {
    case offline
    case unauthorized
    case notFound
    case server(status: Int)
    case invalidResponse
}

public struct APIClient: Sendable {
    public typealias Transport = @Sendable (URLRequest) async throws -> (Data, URLResponse)

    private let baseURL: URL
    private let token: String
    private let transport: Transport

    public init(baseURL: URL, token: String, transport: @escaping Transport) {
        self.baseURL = baseURL
        self.token = token
        self.transport = transport
    }

    /// GET /todos?search=<text>
    public func todos(matching text: String) async throws -> [Todo] {
        // TODO 1: build the URL safely, send, decode
        []
    }

    /// POST /todos with a JSON body
    public func create(_ todo: Todo) async throws -> Todo {
        // TODO 2: method, body, Content-Type
        todo
    }

    // TODO 3: write one private send function that both use. It should
    //   - add "Authorization: Bearer <token>"
    //   - turn URLError.notConnectedToInternet into .offline, and leave other errors alone
    //   - map 401, 404 and other non-2xx statuses to APIError
    //   - throw .invalidResponse when the body can't be decoded
}
