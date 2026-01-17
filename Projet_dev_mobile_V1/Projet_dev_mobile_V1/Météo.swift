struct Location: Codable {
    let name: String
    let lat: Double
    let lon: Double
}

struct ForecastResponse: Codable {
    let forecast: Forecast
}

struct Forecast: Codable {
    let forecastday: [Forecastday]
}

struct Forecastday: Codable {
    let date: String
    let day: MarineDay
}

struct MarineDay: Codable {
    let avgtemp_c: Double?
    let maxwind_kph: Double?
    let uv: Double?
    let condition: Condition?
}

struct Condition: Codable {
    let text: String?
}
