import Practice
import Testing

private let orders = [
    Order(customer: "Mia", cents: 500, isPaid: true),
    Order(customer: "Leo", cents: 900, isPaid: true),
    Order(customer: "Mia", cents: 700, isPaid: true),
    Order(customer: "Zoe", cents: 900, isPaid: true),
    Order(customer: "Sam", cents: 9_999, isPaid: false),
]

@Test func totals() {
    #expect(totalByCustomer(orders) == ["Mia": 1200, "Leo": 900, "Zoe": 900])
}

@Test func top() {
    #expect(topCustomers(orders, count: 2) == ["Mia", "Leo"])
    #expect(topCustomers(orders, count: 10) == ["Mia", "Leo", "Zoe"])
}

@Test func composition() {
    let countThenDouble = compose({ (s: String) in s.count }, { $0 * 2 })
    #expect(countThenDouble("abc") == 6)
}

@Test func discounts() {
    #expect(price(1000, applying: [PercentOff(10), AmountOff(100)]) == 800)
    #expect(price(1000, applying: [AmountOff(100), PercentOff(10)]) == 810)
    #expect(price(50, applying: [AmountOff(100)]) == 0)
    #expect(price(99, applying: [PercentOff(10)]) == 90)
}
