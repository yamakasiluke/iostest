import Foundation

struct WeatherSnapshot: Identifiable, Equatable {
    let id = UUID()
    let cityName: String
    let condition: String
    let symbolName: String
    let temperature: Int
    let feelsLike: Int
    let high: Int
    let low: Int
    let precipitationChance: Int
    let windSpeed: Int
    let humidity: Int
    let uvIndex: Int
    let hourly: [HourlyForecast]
    let daily: [DailyForecast]

    static let sampleCities: [WeatherSnapshot] = [
        WeatherSnapshot(
            cityName: "San Francisco",
            condition: "Foggy",
            symbolName: "cloud.fog.fill",
            temperature: 58,
            feelsLike: 56,
            high: 63,
            low: 52,
            precipitationChance: 12,
            windSpeed: 11,
            humidity: 84,
            uvIndex: 4,
            hourly: [
                HourlyForecast(timeLabel: "Now", symbolName: "cloud.fog.fill", temperature: 58),
                HourlyForecast(timeLabel: "10 AM", symbolName: "cloud.sun.fill", temperature: 60),
                HourlyForecast(timeLabel: "11 AM", symbolName: "sun.max.fill", temperature: 62),
                HourlyForecast(timeLabel: "12 PM", symbolName: "sun.max.fill", temperature: 63),
                HourlyForecast(timeLabel: "1 PM", symbolName: "wind", temperature: 61),
                HourlyForecast(timeLabel: "2 PM", symbolName: "sun.max.fill", temperature: 62)
            ],
            daily: [
                DailyForecast(day: "Today", symbolName: "cloud.sun.fill", high: 63, low: 52),
                DailyForecast(day: "Tue", symbolName: "sun.max.fill", high: 66, low: 53),
                DailyForecast(day: "Wed", symbolName: "wind", high: 64, low: 51),
                DailyForecast(day: "Thu", symbolName: "cloud.drizzle.fill", high: 60, low: 50),
                DailyForecast(day: "Fri", symbolName: "sun.max.fill", high: 65, low: 52)
            ]
        ),
        WeatherSnapshot(
            cityName: "New York",
            condition: "Sunny",
            symbolName: "sun.max.fill",
            temperature: 76,
            feelsLike: 79,
            high: 81,
            low: 68,
            precipitationChance: 5,
            windSpeed: 7,
            humidity: 58,
            uvIndex: 7,
            hourly: [
                HourlyForecast(timeLabel: "Now", symbolName: "sun.max.fill", temperature: 76),
                HourlyForecast(timeLabel: "10 AM", symbolName: "sun.max.fill", temperature: 78),
                HourlyForecast(timeLabel: "11 AM", symbolName: "sun.max.fill", temperature: 80),
                HourlyForecast(timeLabel: "12 PM", symbolName: "sun.max.fill", temperature: 81),
                HourlyForecast(timeLabel: "1 PM", symbolName: "cloud.sun.fill", temperature: 80),
                HourlyForecast(timeLabel: "2 PM", symbolName: "cloud.sun.fill", temperature: 79)
            ],
            daily: [
                DailyForecast(day: "Today", symbolName: "sun.max.fill", high: 81, low: 68),
                DailyForecast(day: "Tue", symbolName: "cloud.sun.fill", high: 79, low: 67),
                DailyForecast(day: "Wed", symbolName: "cloud.bolt.rain.fill", high: 74, low: 65),
                DailyForecast(day: "Thu", symbolName: "cloud.sun.fill", high: 77, low: 66),
                DailyForecast(day: "Fri", symbolName: "sun.max.fill", high: 80, low: 69)
            ]
        ),
        WeatherSnapshot(
            cityName: "Seattle",
            condition: "Light Rain",
            symbolName: "cloud.rain.fill",
            temperature: 54,
            feelsLike: 51,
            high: 57,
            low: 47,
            precipitationChance: 68,
            windSpeed: 9,
            humidity: 90,
            uvIndex: 2,
            hourly: [
                HourlyForecast(timeLabel: "Now", symbolName: "cloud.rain.fill", temperature: 54),
                HourlyForecast(timeLabel: "10 AM", symbolName: "cloud.rain.fill", temperature: 55),
                HourlyForecast(timeLabel: "11 AM", symbolName: "cloud.drizzle.fill", temperature: 56),
                HourlyForecast(timeLabel: "12 PM", symbolName: "cloud.fill", temperature: 57),
                HourlyForecast(timeLabel: "1 PM", symbolName: "cloud.drizzle.fill", temperature: 56),
                HourlyForecast(timeLabel: "2 PM", symbolName: "cloud.rain.fill", temperature: 55)
            ],
            daily: [
                DailyForecast(day: "Today", symbolName: "cloud.rain.fill", high: 57, low: 47),
                DailyForecast(day: "Tue", symbolName: "cloud.drizzle.fill", high: 58, low: 46),
                DailyForecast(day: "Wed", symbolName: "cloud.fill", high: 61, low: 48),
                DailyForecast(day: "Thu", symbolName: "cloud.rain.fill", high: 56, low: 45),
                DailyForecast(day: "Fri", symbolName: "cloud.sun.fill", high: 62, low: 49)
            ]
        )
    ]
}

struct HourlyForecast: Identifiable, Equatable {
    let id = UUID()
    let timeLabel: String
    let symbolName: String
    let temperature: Int
}

struct DailyForecast: Identifiable, Equatable {
    let id = UUID()
    let day: String
    let symbolName: String
    let high: Int
    let low: Int
}
