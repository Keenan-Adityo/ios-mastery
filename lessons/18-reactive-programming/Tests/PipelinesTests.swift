import Combine
import Practice
import Testing

@Test func cleansSearchTerms() {
    let text = PassthroughSubject<String, Never>()
    var received: [String] = []
    let subscription = searchTerms(from: text.eraseToAnyPublisher()).sink { received.append($0) }
    ["s", "sw", " sw ", "swift", "", "swift", "ui"].forEach(text.send)
    #expect(received == ["sw", "swift", "ui"])
    subscription.cancel()
}

@Test func validatesSignIn() {
    let email = CurrentValueSubject<String, Never>("")
    let password = CurrentValueSubject<String, Never>("")
    var received: [Bool] = []
    let subscription = canSignIn(
        email: email.eraseToAnyPublisher(),
        password: password.eraseToAnyPublisher()
    ).sink { received.append($0) }
    email.send("ada@example.com")
    password.send("1234567")
    password.send("12345678")
    password.send("123456789")
    email.send("ada")
    #expect(received == [false, true, false])
    subscription.cancel()
}

private struct Offline: Error {}

@Test func latestSearchWins() {
    let terms = PassthroughSubject<String, Never>()
    let requests = ["a": PassthroughSubject<[String], Offline>(), "b": PassthroughSubject<[String], Offline>()]
    var received: [[String]] = []
    let subscription = results(for: terms.eraseToAnyPublisher()) { requests[$0]!.eraseToAnyPublisher() }
        .sink { received.append($0) }
    terms.send("a")
    terms.send("b")
    requests["a"]!.send(["too late"])
    requests["b"]!.send(["b1"])
    #expect(received == [["b1"]])
    subscription.cancel()
}

@Test func survivesFailure() {
    let terms = PassthroughSubject<String, Never>()
    var received: [[String]] = []
    let subscription = results(for: terms.eraseToAnyPublisher()) { term -> AnyPublisher<[String], Offline> in
        term == "bad"
            ? Fail(error: Offline()).eraseToAnyPublisher()
            : Just([term]).setFailureType(to: Offline.self).eraseToAnyPublisher()
    }.sink { received.append($0) }
    terms.send("bad")
    terms.send("good")
    #expect(received == [[], ["good"]])
    subscription.cancel()
}
