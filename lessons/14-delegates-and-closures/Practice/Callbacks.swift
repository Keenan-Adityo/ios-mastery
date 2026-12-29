import Foundation

// 1. Delegate. Make `delegate` weak. What must change in the protocol first?
public protocol SearchBoxDelegate {
    func searchBox(_ searchBox: SearchBox, didSearchFor text: String)
    func searchBoxDidClear(_ searchBox: SearchBox)
}

public final class SearchBox {
    public var delegate: SearchBoxDelegate?
    public init() {}

    /// Trims spaces. Tells the delegate about the search, or about clearing if nothing is left.
    public func submit(_ text: String) {
        // TODO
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

public struct NotImplemented: Error {}

extension LegacyShop {
    // 2. Wrap both callback functions with a checked continuation.
    public func user(id: Int) async throws -> User {
        // TODO
        throw NotImplemented()
    }

    public func orders(for user: User) async throws -> [Int] {
        // TODO
        throw NotImplemented()
    }

    // 3. Fetch the user, then their orders, and return for example "Ada spent 1200".
    public func totalSpent(byUser id: Int) async throws -> String {
        // TODO
        throw NotImplemented()
    }
}
