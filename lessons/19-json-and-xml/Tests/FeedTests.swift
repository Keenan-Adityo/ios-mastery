import Foundation
import Practice
import Testing

private let feed = Data("""
{
  "articles": [
    {"article_id": 1, "title": "Swift 6", "published_at": "2026-01-02T03:04:05Z", "kind": "news", "tags": ["swift"]},
    {"article_id": "oops", "title": "Broken"},
    {"article_id": 2, "title": "Live", "published_at": "2026-01-02T03:04:05Z", "kind": "podcast"}
  ]
}
""".utf8)

private let date = Date(timeIntervalSince1970: 1_767_323_045)

@Test func decodesAndSkipsBrokenElements() throws {
    #expect(try decodeFeed(feed) == [
        Article(id: 1, title: "Swift 6", publishedAt: date, kind: .news, tags: ["swift"]),
        Article(id: 2, title: "Live", publishedAt: date, kind: .unknown, tags: []),
    ])
}

@Test func failsWithoutArticles() {
    #expect(throws: DecodingError.self) { try decodeFeed(Data("{}".utf8)) }
}

@Test func encodes() throws {
    let article = Article(id: 1, title: "Hi", publishedAt: date, kind: .news, tags: [])
    #expect(try encodeArticle(article) == """
    {"article_id":1,"kind":"news","published_at":"2026-01-02T03:04:05Z","tags":[],"title":"Hi"}
    """)
}

@Test func parsesXML() {
    let xml = Data("<rss><item><title>One &amp; two</title></item><item><title>Three</title></item></rss>".utf8)
    #expect(titles(inXML: xml) == ["One & two", "Three"])
}
