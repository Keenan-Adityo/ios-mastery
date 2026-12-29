import Practice
import Testing

@Test func splitsIntoPages() {
    #expect(pages(of: [1, 2, 3, 4], size: 2) == [[1, 2], [3, 4]])
    #expect(pages(of: [1, 2, 3, 4, 5], size: 2) == [[1, 2], [3, 4], [5]])
    #expect(pages(of: [], size: 2) == [])
}

@Test(arguments: [(1, 0), (3, 1), (5, 2), (7, 3), (9, 4)])
func findsEveryElement(target: Int, index: Int) {
    #expect(binarySearch([1, 3, 5, 7, 9], for: target) == index)
}

@Test func missingElement() {
    #expect(binarySearch([1, 3, 5], for: 4) == nil)
    #expect(binarySearch([], for: 4) == nil)
}

@Test func playersAreIndependent() {
    let first = Player()
    let second = Player()
    first.settings.volume = 10
    #expect(second.settings.volume == 5)
}
