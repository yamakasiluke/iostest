import SwiftUI

struct ContentView: View {
    @State private var selectedCityName = WeatherSnapshot.sampleCities[0].cityName

    private var selectedCity: WeatherSnapshot {
        WeatherSnapshot.sampleCities.first { $0.cityName == selectedCityName } ?? WeatherSnapshot.sampleCities[0]
    }

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.06, green: 0.11, blue: 0.29),
                    Color(red: 0.12, green: 0.38, blue: 0.64),
                    Color(red: 0.48, green: 0.72, blue: 0.90)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    cityPicker
                    heroCard
                    hourlyForecastSection
                    dailyForecastSection
                    highlightsSection
                }
                .padding(20)
            }
        }
    }

    private var cityPicker: some View {
        Picker("City", selection: $selectedCityName) {
            ForEach(WeatherSnapshot.sampleCities) { city in
                Text(city.cityName).tag(city.cityName)
            }
        }
        .pickerStyle(.segmented)
    }

    private var heroCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(selectedCity.cityName)
                .font(.largeTitle.weight(.bold))
            Text(selectedCity.condition)
                .font(.title3.weight(.semibold))
                .foregroundStyle(.white.opacity(0.88))

            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("\(selectedCity.temperature)°")
                        .font(.system(size: 72, weight: .thin, design: .rounded))
                    Text("Feels like \(selectedCity.feelsLike)°")
                        .font(.headline)
                        .foregroundStyle(.white.opacity(0.78))
                }

                Spacer()

                Image(systemName: selectedCity.symbolName)
                    .font(.system(size: 56))
                    .symbolRenderingMode(.multicolor)
            }

            HStack(spacing: 16) {
                Label("H: \(selectedCity.high)°", systemImage: "arrow.up")
                Label("L: \(selectedCity.low)°", systemImage: "arrow.down")
            }
            .font(.headline)
            .foregroundStyle(.white.opacity(0.85))
        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white.opacity(0.16))
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(.white.opacity(0.18), lineWidth: 1)
        )
    }

    private var hourlyForecastSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("Hourly Forecast")

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(selectedCity.hourly) { hour in
                        VStack(spacing: 10) {
                            Text(hour.timeLabel)
                                .font(.subheadline.weight(.medium))
                            Image(systemName: hour.symbolName)
                                .font(.title3)
                                .symbolRenderingMode(.multicolor)
                            Text("\(hour.temperature)°")
                                .font(.headline)
                        }
                        .foregroundStyle(.white)
                        .frame(width: 84)
                        .padding(.vertical, 16)
                        .background(.white.opacity(0.12))
                        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
                    }
                }
            }
        }
    }

    private var dailyForecastSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("5-Day Forecast")

            VStack(spacing: 12) {
                ForEach(selectedCity.daily) { day in
                    HStack {
                        Text(day.day)
                            .font(.headline)
                        Spacer()
                        Image(systemName: day.symbolName)
                            .symbolRenderingMode(.multicolor)
                        Spacer()
                        Text("\(day.low)°")
                            .foregroundStyle(.white.opacity(0.72))
                        Text("\(day.high)°")
                            .fontWeight(.semibold)
                    }
                    .foregroundStyle(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 14)
                    .background(.white.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                }
            }
        }
    }

    private var highlightsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("Highlights")

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                metricCard(title: "Precipitation", value: "\(selectedCity.precipitationChance)%", symbolName: "cloud.rain")
                metricCard(title: "Wind", value: "\(selectedCity.windSpeed) mph", symbolName: "wind")
                metricCard(title: "Humidity", value: "\(selectedCity.humidity)%", symbolName: "humidity.fill")
                metricCard(title: "UV Index", value: "\(selectedCity.uvIndex)", symbolName: "sun.max")
            }
        }
    }

    private func metricCard(title: String, value: String, symbolName: String) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            Label(title, systemImage: symbolName)
                .font(.subheadline.weight(.medium))
                .foregroundStyle(.white.opacity(0.74))
            Text(value)
                .font(.title2.weight(.bold))
                .foregroundStyle(.white)
        }
        .frame(maxWidth: .infinity, minHeight: 112, alignment: .leading)
        .padding(18)
        .background(.white.opacity(0.12))
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
    }

    private func sectionTitle(_ text: String) -> some View {
        Text(text)
            .font(.title3.weight(.semibold))
            .foregroundStyle(.white)
    }
}

#Preview {
    ContentView()
}
