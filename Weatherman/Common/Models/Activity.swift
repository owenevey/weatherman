import Foundation

struct Activity: Identifiable, Hashable {
    let id: UUID
    var name: String
    var iconName: String
    var criteria: WeatherCriteria
    var opportunities: [OpportunityWindow]
}
