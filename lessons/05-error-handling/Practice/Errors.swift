public enum AgeError: Error, Equatable {
    case empty
    case notANumber(String)
    case outOfRange(Int)
}

// 1. Parse an age from 0 to 130. Throw the matching error otherwise.
public func parseAge(_ text: String) throws -> Int {
    // TODO
    -1
}

// 2. A message for the user. Handle every AgeError without `default`.
public func message(for error: AgeError) -> String {
    // TODO:
    //   empty       -> "Please enter your age."
    //   notANumber  -> "\"abc\" is not a number."
    //   outOfRange  -> "Age must be between 0 and 130."
    ""
}

// 3. Parse every text and keep both outcomes, in order.
public func parseAll(_ texts: [String]) -> [Result<Int, any Error>] {
    // TODO: Result has an initializer that takes a throwing closure
    []
}

// 4. Run `work` until it succeeds, at most `attempts` times. If all fail, throw the last error.
//    Require attempts >= 1: a smaller number is a programmer mistake.
public func retry<T>(attempts: Int, _ work: () throws -> T) throws -> T {
    // TODO
    try work()
}
