import Foundation

struct WeatherCriteria: Hashable {
    var minTemp: Double?
    var maxTemp: Double?
    var maxPrecipChance: Double?
    var requireNoRain: Bool = false
    var maxWindSpeed: Double?
    var minUVIndex: Double?
    var preferredStartHour: Int
    var preferredEndHour: Int
}
