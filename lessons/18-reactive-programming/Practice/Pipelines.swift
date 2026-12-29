import Combine

// 1. Clean up typed text: trim spaces, ignore anything shorter than 2 characters,
//    and don't send the same term twice in a row.
public func searchTerms(from text: AnyPublisher<String, Never>) -> AnyPublisher<String, Never> {
    // TODO
    text
}

// 2. True when the email contains "@" and the password has at least 8 characters.
//    Send a value only when the answer changes.
public func canSignIn(
    email: AnyPublisher<String, Never>,
    password: AnyPublisher<String, Never>
) -> AnyPublisher<Bool, Never> {
    // TODO: combineLatest
    Empty().eraseToAnyPublisher()
}

// 3. Search for every term. A new term replaces the search that is still running.
//    A failed search gives [], and later terms must still work.
public func results<E: Error>(
    for terms: AnyPublisher<String, Never>,
    search: @escaping (String) -> AnyPublisher<[String], E>
) -> AnyPublisher<[String], Never> {
    // TODO
    Empty().eraseToAnyPublisher()
}
