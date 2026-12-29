import Practice
import Testing

@Test func parsesValidAges() throws {
    #expect(try parseAge("0") == 0)
    #expect(try parseAge("130") == 130)
}

@Test func rejectsInvalidAges() {
    #expect(throws: AgeError.empty) { try parseAge("") }
    #expect(throws: AgeError.notANumber("abc")) { try parseAge("abc") }
    #expect(throws: AgeError.outOfRange(131)) { try parseAge("131") }
    #expect(throws: AgeError.outOfRange(-1)) { try parseAge("-1") }
}

@Test func messages() {
    #expect(message(for: .empty) == "Please enter your age.")
    #expect(message(for: .notANumber("abc")) == "\"abc\" is not a number.")
    #expect(message(for: .outOfRange(200)) == "Age must be between 0 and 130.")
}

@Test func keepsBothOutcomes() throws {
    let results = parseAll(["20", "x"])
    try #require(results.count == 2)
    #expect(try results[0].get() == 20)
    #expect(throws: AgeError.notANumber("x")) { try results[1].get() }
}

private struct Flaky: Error, Equatable { let attempt: Int }

@Test func retriesUntilSuccess() throws {
    var calls = 0
    let value = try retry(attempts: 3) {
        calls += 1
        if calls < 3 { throw Flaky(attempt: calls) }
        return "ok"
    }
    #expect(value == "ok")
    #expect(calls == 3)
}

@Test func retryThrowsTheLastError() {
    var calls = 0
    #expect(throws: Flaky(attempt: 2)) {
        try retry(attempts: 2) {
            calls += 1
            throw Flaky(attempt: calls)
        }
    }
    #expect(calls == 2)
}
