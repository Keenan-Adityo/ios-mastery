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
        let url = baseURL
            .appending(path: "todos")
            .appending(queryItems: [URLQueryItem(name: "search", value: text)])
        return try await send(URLRequest(url: url))
    }

    /// POST /todos with a JSON body
    public func create(_ todo: Todo) async throws -> Todo {
        var request = URLRequest(url: baseURL.appending(path: "todos"))
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(todo)
        return try await send(request)
    }

    private func send<Response: Decodable>(_ request: URLRequest) async throws -> Response {
        var request = request
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await transport(request)
        } catch let error as URLError where error.code == .notConnectedToInternet {
            throw APIError.offline
        }

        guard let http = response as? HTTPURLResponse else { throw APIError.invalidResponse }
        switch http.statusCode {
        case 200..<300: break
        case 401: throw APIError.unauthorized
        case 404: throw APIError.notFound
        default: throw APIError.server(status: http.statusCode)
        }

        do {
            return try JSONDecoder().decode(Response.self, from: data)
        } catch {
            throw APIError.invalidResponse
        }
    }
}
