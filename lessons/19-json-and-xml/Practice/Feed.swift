import Foundation

public struct Article: Codable, Equatable, Sendable {
    public enum Kind: String, Codable, Sendable {
        case news, opinion, unknown
        // TODO 1: decode any other text as .unknown
    }

    public let id: Int
    public let title: String
    public let publishedAt: Date
    public let kind: Kind
    public let tags: [String]

    public init(id: Int, title: String, publishedAt: Date, kind: Kind, tags: [String]) {
        self.id = id
        self.title = title
        self.publishedAt = publishedAt
        self.kind = kind
        self.tags = tags
    }

    // TODO 2: the server calls the id "article_id" and the date "published_at".
    // TODO 3: "tags" may be missing. Treat that as [].
}

// TODO 4: decode {"articles": [...]}, and skip elements that can't be decoded.
//         Dates are ISO 8601.
public func decodeFeed(_ data: Data) throws -> [Article] {
    []
}

// TODO 5: encode with the server's key names, ISO 8601 dates and sorted keys.
public func encodeArticle(_ article: Article) throws -> String {
    ""
}

// TODO 6: collect the text of every <title> element with XMLParser.
public func titles(inXML data: Data) -> [String] {
    []
}
