import Foundation

// Only class instances can be referenced weakly, so the protocol is limited to classes.
public protocol SearchBoxDelegate: AnyObject {
    func searchBox(_ searchBox: SearchBox, didSearchFor text: String)
    func searchBoxDidClear(_ searchBox: SearchBox)
}

public final class SearchBox {
    public weak var delegate: SearchBoxDelegate?
    public init() {}

    /// Trims spaces. Tells the delegate about the search, or about clearing if nothing is left.
    public func submit(_ text: String) {
        let text = text.trimmingCharacters(in: .whitespaces)
        if text.isEmpty {
            delegate?.searchBoxDidClear(self)
        } else {
            delegate?.searchBox(self, didSearchFor: text)
        }
    }
}

// An older API you can't change.
public struct User: Equatable, Sendable {
    public let id: Int
    public let name: String
}

public enum ShopError: Error, Equatable { case unknownUser }

public final class LegacyShop: Sendable {
    public init() {}

    public func fetchUser(id: Int, completion: @escaping @Sendable (Result<User, any Error>) -> Void) {
        DispatchQueue.global().async {
            completion(id == 1 ? .success(User(id: 1, name: "Ada")) : .failure(ShopError.unknownUser))
        }
    }

    public func fetchOrders(for user: User, completion: @escaping @Sendable (Result<[Int], any Error>) -> Void) {
        DispatchQueue.global().async { completion(.success([500, 700])) }
    }
}

extension LegacyShop {
    // 2. Wrap both callback functions with a checked continuation.
    public func user(id: Int) async throws -> User {
        try await withCheckedThrowingContinuation { continuation in
            fetchUser(id: id) { continuation.resume(with: $0) }
        }
    }

    public func orders(for user: User) async throws -> [Int] {
        try await withCheckedThrowingContinuation { continuation in
            fetchOrders(for: user) { continuation.resume(with: $0) }
        }
    }

    // 3. Fetch the user, then their orders, and return for example "Ada spent 1200".
    public func totalSpent(byUser id: Int) async throws -> String {
        let user = try await user(id: id)
        let orders = try await orders(for: user)
        return "\(user.name) spent \(orders.reduce(0, +))"
    }
}
