import Foundation

struct OpportunityWindow: Hashable {
    var id = UUID()
    var date: Date
    var dayOfWeek: String
    var timeSlot: String
    var matchScore: Int
    var temp: Double
    var precipChance: Double
    var windSpeed: Double
    var uvIndex: Double
    var summary: String
}
