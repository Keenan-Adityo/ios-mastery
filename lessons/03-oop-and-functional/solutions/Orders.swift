public struct Order: Equatable, Sendable {
    public let customer: String
    public let cents: Int
    public let isPaid: Bool
    public init(customer: String, cents: Int, isPaid: Bool) {
        self.customer = customer
        self.cents = cents
        self.isPaid = isPaid
    }
}

// 1. Sum of all paid orders, per customer. Leave out customers who have paid nothing.
public func totalByCustomer(_ orders: [Order]) -> [String: Int] {
    orders.filter(\.isPaid).reduce(into: [:]) { totals, order in
        totals[order.customer, default: 0] += order.cents
    }
}

// 2. The names of the `count` customers who paid most, highest first. Break ties by name, A to Z.
public func topCustomers(_ orders: [Order], count: Int) -> [String] {
    totalByCustomer(orders)
        .sorted { $0.value == $1.value ? $0.key < $1.key : $0.value > $1.value }
        .prefix(count)
        .map(\.key)
}

// 3. Return a function that runs `f` first, then `g`.
public func compose<A, B, C>(_ f: @escaping (A) -> B, _ g: @escaping (B) -> C) -> (A) -> C {
    { g(f($0)) }
}

// 4. Discounts as a protocol instead of a class hierarchy.
public protocol Discount {
    func apply(to cents: Int) -> Int
}

/// Takes a whole-number percentage off, rounding the discount down.
public struct PercentOff: Discount {
    public let percent: Int
    public init(_ percent: Int) { self.percent = percent }
    public func apply(to cents: Int) -> Int {
        cents - cents * percent / 100
    }
}

/// Takes a fixed amount off, but never goes below zero.
public struct AmountOff: Discount {
    public let amount: Int
    public init(_ amount: Int) { self.amount = amount }
    public func apply(to cents: Int) -> Int {
        max(0, cents - amount)
    }
}

/// Applies every discount in order.
public func price(_ cents: Int, applying discounts: [any Discount]) -> Int {
    discounts.reduce(cents) { $1.apply(to: $0) }
}
