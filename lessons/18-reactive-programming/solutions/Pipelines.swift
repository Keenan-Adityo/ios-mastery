import Combine
import Foundation

// 1. Clean up typed text: trim spaces, ignore anything shorter than 2 characters,
//    and don't send the same term twice in a row.
public func searchTerms(from text: AnyPublisher<String, Never>) -> AnyPublisher<String, Never> {
    text
        .map { $0.trimmingCharacters(in: .whitespaces) }
        .filter { $0.count >= 2 }
        .removeDuplicates()
        .eraseToAnyPublisher()
}

// 2. True when the email contains "@" and the password has at least 8 characters.
//    Send a value only when the answer changes.
public func canSignIn(
    email: AnyPublisher<String, Never>,
    password: AnyPublisher<String, Never>
) -> AnyPublisher<Bool, Never> {
    email.combineLatest(password)
        .map { email, password in email.contains("@") && password.count >= 8 }
        .removeDuplicates()
        .eraseToAnyPublisher()
}

// 3. Search for every term. A new term replaces the search that is still running.
//    A failed search gives [], and later terms must still work.
public func results<E: Error>(
    for terms: AnyPublisher<String, Never>,
    search: @escaping (String) -> AnyPublisher<[String], E>
) -> AnyPublisher<[String], Never> {
    terms
        // The error is replaced inside, so it ends one search and not the whole stream.
        .map { search($0).replaceError(with: []) }
        .switchToLatest()
        .eraseToAnyPublisher()
}
