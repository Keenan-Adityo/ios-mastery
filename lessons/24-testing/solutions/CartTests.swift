import Practice
import Testing

struct CartTests {
    private var cart = Cart()

    @Test func emptyCartCostsNothing() {
        #expect(cart.subtotal == 0)
        #expect(cart.total == 0)
    }

    @Test mutating func addingAgainIncreasesQuantity() throws {
        try cart.add("Tea", price: 300)
        try cart.add("Tea", price: 300, quantity: 2)
        #expect(cart.quantity(of: "Tea") == 3)
        #expect(cart.subtotal == 900)
    }

    @Test(arguments: [0, -1])
    func rejectsQuantity(_ quantity: Int) {
        var cart = Cart()
        #expect(throws: CartError.invalidQuantity) {
            try cart.add("Tea", price: 300, quantity: quantity)
        }
        #expect(cart.quantity(of: "Tea") == 0)
    }

    // Both sides of the limit, and the limit itself.
    @Test(arguments: [(4_999, 500), (5_000, 0), (5_001, 0)])
    func shipping(subtotal: Int, expected: Int) throws {
        var cart = Cart()
        try cart.add("Item", price: subtotal)
        #expect(cart.shipping == expected)
    }

    @Test(arguments: ["SAVE10", "save10"])
    func discount(code: String) throws {
        var cart = Cart()
        try cart.add("Item", price: 1_000)
        try cart.apply(code: code)
        #expect(cart.total == 1_400)
    }

    @Test mutating func unknownCodeChangesNothing() throws {
        try cart.add("Item", price: 1_000)
        #expect(throws: CartError.unknownCode) { try cart.apply(code: "FREE") }
        #expect(cart.total == 1_500)
    }
}
