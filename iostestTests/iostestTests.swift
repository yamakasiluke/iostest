import Testing
@testable import iostest

struct iostestTests {
    @MainActor
    @Test func sampleCitiesContainConsistentForecasts() async throws {
        let cities = WeatherSnapshot.sampleCities

        #expect(cities.count == 3)
        #expect(cities.allSatisfy { $0.hourly.count >= 5 })
        #expect(cities.allSatisfy { $0.daily.count == 5 })
        #expect(cities.allSatisfy { $0.high >= $0.low })
    }
}
