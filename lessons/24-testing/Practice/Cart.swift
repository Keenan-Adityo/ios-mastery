public enum CartError: Error, Equatable {
    case invalidQuantity
    case unknownCode
}

/// All amounts are in cents.
public struct Cart {
    private struct Line {
        let price: Int
        let quantity: Int
    }

    private var lines: [String: Line] = [:]
    private var percentOff = 0

    public init() {}

    public func quantity(of name: String) -> Int { lines[name]?.quantity ?? 0 }

    /// The sum of all lines, before any discount.
    public var subtotal: Int {
        lines.values.reduce(0) { $0 + $1.price * $1.quantity }
    }

    /// 500 cents. Free from a subtotal of 5,000, and for an empty cart.
    public var shipping: Int {
        subtotal == 0 ? 0 : subtotal >= 5_000 ? 0 : 500
    }

    /// Subtotal minus the discount, plus shipping.
    public var total: Int {
        subtotal - subtotal * percentOff / 100 + shipping
    }

    /// Adding the same product again increases its quantity. The quantity must be positive.
    public mutating func add(_ name: String, price: Int, quantity: Int = 1) throws {
        guard quantity > 0 else { throw CartError.invalidQuantity }
        let existing = lines[name]?.quantity ?? 0
        lines[name] = Line(price: price, quantity: existing + quantity)
    }

    /// "SAVE10" gives 10% off. Upper and lower case don't matter.
    public mutating func apply(code: String) throws {
        guard code.uppercased() == "SAVE10" else { throw CartError.unknownCode }
        percentOff = 10
    }
}
