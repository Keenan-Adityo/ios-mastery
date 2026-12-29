import Foundation
import Practice
import Testing

private func temporaryFile() -> URL {
    URL.temporaryDirectory.appending(path: "lesson21-\(UUID().uuidString)/notes/notes.json")
}

@Test func missingFileIsEmpty() throws {
    #expect(try NoteStore(fileURL: temporaryFile()).load() == [])
}

@Test func savesAndLoads() throws {
    let url = temporaryFile()
    try NoteStore(fileURL: url).save([Note(title: "A"), Note(title: "B")])
    #expect(try NoteStore(fileURL: url).load() == [Note(title: "A"), Note(title: "B")])
}

@Test func damagedFileIsAnError() throws {
    let url = temporaryFile()
    try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
    try Data("not json".utf8).write(to: url)
    #expect(throws: (any Error).self) { try NoteStore(fileURL: url).load() }
}

@Test func fontSize() throws {
    let name = "lesson21-\(UUID().uuidString)"
    let defaults = try #require(UserDefaults(suiteName: name))
    defer { defaults.removePersistentDomain(forName: name) }
    let settings = Settings(defaults: defaults)
    #expect(settings.fontSize == 16)
    settings.fontSize = 20
    #expect(Settings(defaults: defaults).fontSize == 20)
    settings.fontSize = 500
    #expect(settings.fontSize == 40)
}

@Test func stores() {
    #expect(bestStore(for: .refreshToken) == .keychain)
    #expect(bestStore(for: .darkModeSetting) == .userDefaults)
    #expect(bestStore(for: .downloadedThumbnail) == .cachesFile)
    #expect(bestStore(for: .tenThousandMessages) == .database)
    #expect(bestStore(for: .drawingMadeByUser) == .documentsFile)
}
