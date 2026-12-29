import Practice
import Testing

@Test func folderIsFreed() {
    weak var leaked: Folder?
    do {
        let folder = Folder()
        let file = File(name: "a")
        folder.add(file)
        #expect(file.folder === folder)
        leaked = folder
    }
    #expect(leaked == nil)
}

@Test func profileScreenIsFreed() {
    weak var leaked: ProfileScreen?
    do {
        let screen = ProfileScreen()
        screen.downloader.finish(with: "Ada")
        #expect(screen.title == "Ada")
        leaked = screen
    }
    #expect(leaked == nil)
}

@Test func clockIsFreed() {
    weak var leaked: Clock?
    do {
        let clock = Clock()
        clock.ticker.tick()
        #expect(clock.seconds == 1)
        leaked = clock
    }
    #expect(leaked == nil)
}

@Test func countersKeepTheirOwnValue() {
    #expect(makeCounters().map { $0() } == [0, 1, 2])
}
