import Foundation
import Practice
import Testing

@Test func addsReadings() {
    let log = TemperatureLog()
    log.addReading(20)
    log.addReading(22)
    #expect(log.readings == [20, 22])
    #expect(log.average == 21)
}

@Test func emptyLogHasNoAverage() {
    #expect(TemperatureLog().average == nil)
}

@Test func filters() {
    let log = TemperatureLog()
    [18.0, 25, 30].forEach(log.addReading)
    #expect(log.readings(above: 20) == [25, 30])
}

@Test func parsesCSV() throws {
    let log = try TemperatureLog(csv: "20.5,21")
    #expect(log.readings == [20.5, 21])
}

@Test func rejectsBadCSV() {
    #expect(throws: (any Error).self) { try TemperatureLog(csv: "20,warm") }
}
