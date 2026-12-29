import Testing
import Practice

@Test func displayNames() {
    #expect(displayName(first: "Ada", last: "Lovelace") == "Ada Lovelace")
    #expect(displayName(first: nil, last: "Lovelace") == "Lovelace")
    #expect(displayName(first: "Ada", last: "") == "Ada")
    #expect(displayName(first: nil, last: nil) == "Anonymous")
}

@Test func areas() {
    #expect(Shape.rectangle(width: 2, height: 3).area == 6)
    #expect(Shape.square(side: 4).area == 16)
    #expect(abs(Shape.circle(radius: 1).area - Double.pi) < 0.0001)
}

@Test func playlistIsAValue() {
    let original = Playlist(songs: ["A"])
    #expect(original.adding("B").songs == ["A", "B"])
    #expect(original.adding("A").songs == ["A"])
    #expect(original.songs == ["A"])
}

@Test func mostCommonElement() {
    #expect(mostCommon(in: [1, 2, 2, 3]) == 2)
    #expect(mostCommon(in: "hello") == "l")
    #expect(mostCommon(in: [Int]()) == nil)
}

@Test func config() {
    let text = """
    # server
    host = example.com

    query = a=b
    broken line
    """
    #expect(parseConfig(text) == ["host": "example.com", "query": "a=b"])
}
