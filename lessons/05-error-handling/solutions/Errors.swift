public enum AgeError: Error, Equatable {
    case empty
    case notANumber(String)
    case outOfRange(Int)
}

// 1. Parse an age from 0 to 130. Throw the matching error otherwise.
public func parseAge(_ text: String) throws -> Int {
    guard !text.isEmpty else { throw AgeError.empty }
    guard let age = Int(text) else { throw AgeError.notANumber(text) }
    guard (0...130).contains(age) else { throw AgeError.outOfRange(age) }
    return age
}

// 2. A message for the user. Handle every AgeError without `default`.
public func message(for error: AgeError) -> String {
    switch error {
    case .empty: "Please enter your age."
    case .notANumber(let text): "\"\(text)\" is not a number."
    case .outOfRange: "Age must be between 0 and 130."
    }
}

// 3. Parse every text and keep both outcomes, in order.
public func parseAll(_ texts: [String]) -> [Result<Int, any Error>] {
    texts.map { text in Result { try parseAge(text) } }
}

// 4. Run `work` until it succeeds, at most `attempts` times. If all fail, throw the last error.
//    Require attempts >= 1: a smaller number is a programmer mistake.
public func retry<T>(attempts: Int, _ work: () throws -> T) throws -> T {
    precondition(attempts >= 1, "attempts must be at least 1")
    for _ in 1..<attempts {
        if let value = try? work() { return value }
    }
    // The last attempt is outside the loop so its error reaches the caller.
    return try work()
}
