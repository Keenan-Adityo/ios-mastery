import Practice
import Testing

private final class Spy: SearchBoxDelegate {
    var events: [String] = []
    func searchBox(_ searchBox: SearchBox, didSearchFor text: String) { events.append(text) }
    func searchBoxDidClear(_ searchBox: SearchBox) { events.append("<clear>") }
}

@Test func delegateHearsAboutEvents() {
    let box = SearchBox()
    let spy = Spy()
    box.delegate = spy
    box.submit("  swift ")
    box.submit("   ")
    #expect(spy.events == ["swift", "<clear>"])
}

@Test func delegateIsNotRetained() {
    let box = SearchBox()
    weak var leaked: Spy?
    do {
        let spy = Spy()
        box.delegate = spy
        leaked = spy
    }
    #expect(leaked == nil)
}

@Test func wrapsCallbacks() async throws {
    let shop = LegacyShop()
    let user = try await shop.user(id: 1)
    #expect(user.name == "Ada")
    #expect(try await shop.orders(for: user) == [500, 700])
}

@Test func chainsWithoutNesting() async throws {
    #expect(try await LegacyShop().totalSpent(byUser: 1) == "Ada spent 1200")
    await #expect(throws: ShopError.unknownUser) {
        try await LegacyShop().totalSpent(byUser: 2)
    }
}
