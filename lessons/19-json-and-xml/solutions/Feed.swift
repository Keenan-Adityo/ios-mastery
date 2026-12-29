import Foundation

public struct Article: Codable, Equatable, Sendable {
    public enum Kind: String, Codable, Sendable {
        case news, opinion, unknown

        public init(from decoder: any Decoder) throws {
            let text = try decoder.singleValueContainer().decode(String.self)
            self = Kind(rawValue: text) ?? .unknown
        }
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

    private enum CodingKeys: String, CodingKey {
        case id = "article_id"
        case title
        case publishedAt = "published_at"
        case kind
        case tags
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(Int.self, forKey: .id)
        title = try container.decode(String.self, forKey: .title)
        publishedAt = try container.decode(Date.self, forKey: .publishedAt)
        kind = try container.decode(Kind.self, forKey: .kind)
        tags = try container.decodeIfPresent([String].self, forKey: .tags) ?? []
    }
}

/// Decoding this never fails, so one bad element can't fail the whole array.
private struct Lossy<Value: Decodable>: Decodable {
    let value: Value?
    init(from decoder: any Decoder) throws {
        value = try? Value(from: decoder)
    }
}

private struct FeedResponse: Decodable {
    let articles: [Lossy<Article>]
}

public func decodeFeed(_ data: Data) throws -> [Article] {
    let decoder = JSONDecoder()
    decoder.dateDecodingStrategy = .iso8601
    return try decoder.decode(FeedResponse.self, from: data).articles.compactMap(\.value)
}

public func encodeArticle(_ article: Article) throws -> String {
    let encoder = JSONEncoder()
    encoder.dateEncodingStrategy = .iso8601
    encoder.outputFormatting = .sortedKeys
    return String(decoding: try encoder.encode(article), as: UTF8.self)
}

public func titles(inXML data: Data) -> [String] {
    let collector = TitleCollector()
    let parser = XMLParser(data: data)
    parser.delegate = collector
    parser.parse()
    return collector.titles
}

private final class TitleCollector: NSObject, XMLParserDelegate {
    private(set) var titles: [String] = []
    private var current: String?

    func parser(
        _ parser: XMLParser, didStartElement elementName: String, namespaceURI: String?,
        qualifiedName: String?, attributes: [String: String]
    ) {
        if elementName == "title" { current = "" }
    }

    func parser(_ parser: XMLParser, foundCharacters string: String) {
        // Called several times for one element, for example around "&amp;".
        current?.append(string)
    }

    func parser(
        _ parser: XMLParser, didEndElement elementName: String, namespaceURI: String?, qualifiedName: String?
    ) {
        guard elementName == "title", let text = current else { return }
        titles.append(text)
        current = nil
    }
}
