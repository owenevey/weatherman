// WeatherPlansVariations.swift
// Weatherman - Weather Habits & Outdoor Routines App
// Custom Modern Design System: Subtle Light Blue Background & Subtle Styling

import SwiftUI
import Combine

// MARK: - Color Palette Helpers

extension Color {
    static let subtleLightBlueBg = Color(red: 0.92, green: 0.96, blue: 0.99)
    static let subtleCardBg = Color.white.opacity(0.85)
    static let softSkyAccent = Color(red: 0.12, green: 0.55, blue: 0.88)
    static let softCyanAccent = Color(red: 0.08, green: 0.68, blue: 0.72)
}

// MARK: - Domain Models

struct WeatherCriteria2: Equatable {
    var minTemp: Double?
    var maxTemp: Double?
    var maxPrecipChance: Double?
    var requireNoRain: Bool = false
    var maxWindSpeed: Double?
    var minUVIndex: Double?
    var preferredStartHour: Int
    var preferredEndHour: Int
}

struct OpportunityWindow2: Identifiable, Equatable {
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

struct Habit: Identifiable, Equatable {
    var id = UUID()
    var name: String
    var iconName: String
    var colorName: String
    var criteria: WeatherCriteria2
    var opportunities: [OpportunityWindow2]

    var accentColor: Color {
        switch colorName {
        case "blue": return Color(red: 0.15, green: 0.50, blue: 0.90)
        case "orange": return Color(red: 0.95, green: 0.50, blue: 0.22)
        case "purple": return Color(red: 0.58, green: 0.35, blue: 0.90)
        case "indigo": return Color(red: 0.35, green: 0.35, blue: 0.88)
        case "green": return Color(red: 0.16, green: 0.70, blue: 0.45)
        case "teal": return Color(red: 0.08, green: 0.68, blue: 0.72)
        default: return Color.softSkyAccent
        }
    }

    var accentGradient: LinearGradient {
        LinearGradient(
            colors: [accentColor, accentColor.opacity(0.75)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    var openingsBadgeText: String {
        if opportunities.isEmpty {
            return "No Openings"
        } else if opportunities.count == 1 {
            return "1 Opening This Week"
        } else {
            return "\(opportunities.count) Openings This Week"
        }
    }
}

// MARK: - App Global Settings Model

class AppSettings: ObservableObject {
    @Published var sundayDigestEnabled: Bool = true
    @Published var digestDeliveryTime: Date = Calendar.current.date(bySettingHour: 8, minute: 0, second: 0, of: Date()) ?? Date()
    @Published var instantAlertsEnabled: Bool = true
    @Published var temperatureUnit: String = "°F (Fahrenheit)"
    @Published var windSpeedUnit: String = "mph"
    @Published var forecastSyncInterval: String = "Every 3 Hours"
    @Published var locationName: String = "San Francisco, CA"
    @Published var useCurrentLocation: Bool = true
}

// MARK: - Sample Data

extension Habit {
    static var samples: [Habit] {
        let now = Date()
        let cal = Calendar.current
        func d(_ days: Int) -> Date { cal.date(byAdding: .day, value: days, to: now)! }

        return [
            Habit(
                name: "Paddleboarding",
                iconName: "figure.water.fitness",
                colorName: "teal",
                criteria: WeatherCriteria2(minTemp: 80, maxTemp: 98, maxPrecipChance: 0.1, requireNoRain: true, maxWindSpeed: 10, minUVIndex: 5, preferredStartHour: 12, preferredEndHour: 17),
                opportunities: [
                    OpportunityWindow2(date: d(2), dayOfWeek: "Tuesday", timeSlot: "12:00 PM - 4:00 PM", matchScore: 98, temp: 84, precipChance: 0.0, windSpeed: 6, uvIndex: 7, summary: "84°F • Glass Water • UV 7 • Wind 6 mph"),
                    OpportunityWindow2(date: d(6), dayOfWeek: "Saturday", timeSlot: "1:00 PM - 5:00 PM", matchScore: 92, temp: 86, precipChance: 0.05, windSpeed: 8, uvIndex: 8, summary: "86°F • Warm & Calm • UV 8")
                ]
            ),
            Habit(
                name: "Outdoor Running",
                iconName: "figure.run",
                colorName: "orange",
                criteria: WeatherCriteria2(minTemp: 55, maxTemp: 75, maxPrecipChance: 0.15, requireNoRain: false, maxWindSpeed: 15, minUVIndex: nil, preferredStartHour: 6, preferredEndHour: 9),
                opportunities: [
                    OpportunityWindow2(date: d(1), dayOfWeek: "Monday", timeSlot: "6:30 AM - 8:30 AM", matchScore: 100, temp: 62, precipChance: 0.0, windSpeed: 5, uvIndex: 2, summary: "62°F • Crisp & Cool • Wind 5 mph"),
                    OpportunityWindow2(date: d(3), dayOfWeek: "Wednesday", timeSlot: "6:00 AM - 8:00 AM", matchScore: 95, temp: 59, precipChance: 0.05, windSpeed: 7, uvIndex: 1, summary: "59°F • Clear Morning Run"),
                    OpportunityWindow2(date: d(5), dayOfWeek: "Friday", timeSlot: "7:00 AM - 9:00 AM", matchScore: 88, temp: 64, precipChance: 0.1, windSpeed: 9, uvIndex: 3, summary: "64°F • Light Breeze")
                ]
            ),
            Habit(
                name: "Beach Volleyball",
                iconName: "figure.volleyball",
                colorName: "purple",
                criteria: WeatherCriteria2(minTemp: 75, maxTemp: 92, maxPrecipChance: 0.15, requireNoRain: true, maxWindSpeed: 12, minUVIndex: 4, preferredStartHour: 14, preferredEndHour: 18),
                opportunities: [
                    OpportunityWindow2(date: d(4), dayOfWeek: "Thursday", timeSlot: "2:00 PM - 6:00 PM", matchScore: 94, temp: 79, precipChance: 0.0, windSpeed: 8, uvIndex: 6, summary: "79°F • Sunny Beach Weather"),
                    OpportunityWindow2(date: d(7), dayOfWeek: "Sunday", timeSlot: "3:00 PM - 6:00 PM", matchScore: 90, temp: 82, precipChance: 0.1, windSpeed: 10, uvIndex: 7, summary: "82°F • Warm Sunset Play")
                ]
            ),
            Habit(
                name: "Stargazing",
                iconName: "moon.stars.fill",
                colorName: "indigo",
                criteria: WeatherCriteria2(minTemp: 45, maxTemp: 80, maxPrecipChance: 0.05, requireNoRain: true, maxWindSpeed: 10, minUVIndex: nil, preferredStartHour: 21, preferredEndHour: 1),
                opportunities: [
                    OpportunityWindow2(date: d(3), dayOfWeek: "Wednesday", timeSlot: "9:30 PM - 11:30 PM", matchScore: 96, temp: 52, precipChance: 0.0, windSpeed: 4, uvIndex: 0, summary: "52°F • Zero Clouds • Low Wind")
                ]
            ),
            Habit(
                name: "Golfing",
                iconName: "figure.golf",
                colorName: "green",
                criteria: WeatherCriteria2(minTemp: 65, maxTemp: 88, maxPrecipChance: 0.1, requireNoRain: true, maxWindSpeed: 14, minUVIndex: nil, preferredStartHour: 8, preferredEndHour: 13),
                opportunities: [
                    OpportunityWindow2(date: d(2), dayOfWeek: "Tuesday", timeSlot: "8:30 AM - 12:30 PM", matchScore: 95, temp: 72, precipChance: 0.0, windSpeed: 7, uvIndex: 5, summary: "72°F • Mild Sun & Fairways"),
                    OpportunityWindow2(date: d(6), dayOfWeek: "Saturday", timeSlot: "9:00 AM - 1:00 PM", matchScore: 91, temp: 76, precipChance: 0.05, windSpeed: 9, uvIndex: 6, summary: "76°F • Excellent Course Weather")
                ]
            )
        ]
    }
}

extension WeatherCriteria2 {
    var timeWindowString: String {
        let formatHour: (Int) -> String = { hour in
            let h = hour % 24
            let period = h >= 12 ? "PM" : "AM"
            let displayH = h % 12 == 0 ? 12 : h % 12
            return "\(displayH)\(period)"
        }
        return "\(formatHour(preferredStartHour)) - \(formatHour(preferredEndHour))"
    }

    var summaryText: String {
        var parts: [String] = []
        if let minT = minTemp { parts.append(">\(Int(minT))°F") }
        if requireNoRain { parts.append("No Rain") } else if let maxP = maxPrecipChance { parts.append("Rain ≤\(Int(maxP * 100))%") }
        if let maxW = maxWindSpeed { parts.append("Wind <\(Int(maxW))mph") }
        if let minU = minUVIndex { parts.append("UV ≥\(Int(minU))") }
        parts.append(timeWindowString)
        return parts.joined(separator: " • ")
    }
}

// MARK: - MAIN MULTI-TAB APPLICATION VIEW

struct ActivityDashboardAppView: View {
    @State private var habits: [Habit] = Habit.samples
    @StateObject private var appSettings = AppSettings()
    @State private var showingAddSheet = false

    var body: some View {
        TabView {
            // TAB 1: Dashboard
            NavigationStack {
                DashboardTabView(habits: $habits, showingAddSheet: $showingAddSheet)
                    .navigationTitle("Radar")
                    .toolbar {
                        ToolbarItem(placement: .primaryAction) {
                            Button(action: { showingAddSheet = true }) {
                                Image(systemName: "plus")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundStyle(Color.white)
                                    .frame(width: 32, height: 32)
                                    .background(
                                        LinearGradient(
                                            colors: [Color.softSkyAccent, Color.softCyanAccent],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .clipShape(Circle())
                                    .shadow(color: Color.softSkyAccent.opacity(0.25), radius: 5, x: 0, y: 2)
                            }
                        }
                    }
            }
            .tabItem {
                Label("Radar", systemImage: "bolt.horizontal.circle.fill")
            }

            // TAB 2: 7-Day Schedule
            NavigationStack {
                ScheduleTabView(habits: $habits)
                    .navigationTitle("7-Day Schedule")
            }
            .tabItem {
                Label("Schedule", systemImage: "calendar.badge.clock")
            }

            // TAB 3: App Settings
            NavigationStack {
                AppSettingsTabView(settings: appSettings, habitsCount: habits.count)
                    .navigationTitle("Preferences")
            }
            .tabItem {
                Label("Settings", systemImage: "gearshape.fill")
            }
        }
        .tint(Color.softSkyAccent)
        .sheet(isPresented: $showingAddSheet) {
            NewActivitySheet { newHabit in
                habits.append(newHabit)
            }
        }
    }
}

#Preview("ActivityDashboardAppView Main") {
    ActivityDashboardAppView()
}

// MARK: - TAB 1: Dashboard Tab View

struct DashboardTabView: View {
    @Binding var habits: [Habit]
    @Binding var showingAddSheet: Bool
    @State private var searchText: String = ""

    var totalOpenings: Int {
        habits.reduce(0) { $0 + $1.opportunities.count }
    }

    var filteredHabits: [Habit] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        if query.isEmpty {
            return habits
        } else {
            return habits.filter { habit in
                habit.name.localizedCaseInsensitiveContains(query) ||
                habit.criteria.summaryText.localizedCaseInsensitiveContains(query)
            }
        }
    }

    var body: some View {
        ZStack {
            // Subtle Light Blue Background Canvas
            Color.subtleLightBlueBg
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 20) {
                    // High-Level Weekly Outlook Hero Card
                    VStack(alignment: .leading, spacing: 14) {
                        HStack {
                            HStack(spacing: 6) {
                                Image(systemName: "sparkles")
                                    .font(.system(size: 11, weight: .bold))
                                Text("WEEKLY OUTSIDE OUTLOOK")
                                    .font(.system(size: 11, weight: .bold))
                            }
                            .foregroundStyle(Color.white.opacity(0.95))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(Color.white.opacity(0.18))
                            .clipShape(Capsule())

                            Spacer()

                            Text("SAN FRANCISCO, CA")
                                .font(.system(size: 10, weight: .bold))
                                .foregroundStyle(Color.white.opacity(0.85))
                                .padding(.horizontal, 9)
                                .padding(.vertical, 4)
                                .background(Color.black.opacity(0.18))
                                .clipShape(Capsule())
                        }

                        VStack(alignment: .leading, spacing: 6) {
                            Text("Ideal Forecast Week Ahead")
                                .font(.system(size: 24, weight: .bold, design: .rounded))
                                .foregroundStyle(Color.white)

                            Text("\(totalOpenings) prime activity windows identified across your \(habits.count) saved routines.")
                                .font(.system(size: 13, weight: .medium))
                                .foregroundStyle(Color.white.opacity(0.92))
                                .fixedSize(horizontal: false, vertical: true)
                        }

                        // Highlight Recommendation Chip
                        HStack(spacing: 8) {
                            Image(systemName: "lightbulb.fill")
                                .font(.system(size: 12))
                                .foregroundStyle(Color.yellow)

                            Text("Top Window: Paddleboarding on Tuesday (84°F • 98% Match)")
                                .font(.system(size: 11, weight: .bold))
                                .foregroundStyle(Color.white)
                                .lineLimit(1)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.black.opacity(0.18))
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                    .padding(20)
                    .background(
                        ZStack {
                            LinearGradient(
                                colors: [
                                    Color(red: 0.12, green: 0.52, blue: 0.88),
                                    Color(red: 0.08, green: 0.65, blue: 0.75)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )

                            Circle()
                                .fill(Color.white.opacity(0.12))
                                .frame(width: 160, height: 160)
                                .offset(x: 120, y: -40)
                                .blur(radius: 20)
                        }
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 24, style: .continuous)
                            .stroke(Color.white.opacity(0.25), lineWidth: 1)
                    )
                    .shadow(color: Color.softSkyAccent.opacity(0.22), radius: 12, x: 0, y: 6)
                    .padding(.horizontal)

                    // Search Bar
                    HStack(spacing: 10) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundStyle(Color.softSkyAccent)

                        TextField("Search routines or weather rules...", text: $searchText)
                            .font(.system(size: 14, weight: .medium))

                        if !searchText.isEmpty {
                            Button(action: { searchText = "" }) {
                                Image(systemName: "xmark.circle.fill")
                                    .font(.system(size: 14))
                                    .foregroundStyle(Color.secondary)
                            }
                        }
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 11)
                    .background(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .fill(Color.white)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .stroke(Color.softSkyAccent.opacity(0.15), lineWidth: 1)
                    )
                    .shadow(color: Color.softSkyAccent.opacity(0.06), radius: 6, x: 0, y: 3)
                    .padding(.horizontal)

                    // Section Header
                    HStack {
                        Text("My Activities & Routines")
                            .font(.system(size: 18, weight: .bold, design: .rounded))
                            .foregroundStyle(Color.primary)
                        Spacer()
                        Text("\(filteredHabits.count) routines")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundStyle(Color.softSkyAccent)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(Color.softSkyAccent.opacity(0.12))
                            .clipShape(Capsule())
                    }
                    .padding(.horizontal)

                    // Activity Cards List
                    VStack(spacing: 14) {
                        ForEach(filteredHabits) { habit in
                            NavigationLink(destination: ActivityDetailView(habit: binding(for: habit))) {
                                HStack(spacing: 16) {
                                    // Icon Box with dual gradient
                                    ZStack {
                                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                                            .fill(habit.accentGradient)
                                            .frame(width: 56, height: 56)
                                            .shadow(color: habit.accentColor.opacity(0.3), radius: 6, x: 0, y: 3)

                                        Image(systemName: habit.iconName)
                                            .font(.system(size: 24, weight: .semibold))
                                            .foregroundStyle(Color.white)
                                    }

                                    VStack(alignment: .leading, spacing: 5) {
                                        Text(habit.name)
                                            .font(.system(size: 16, weight: .bold))
                                            .foregroundStyle(Color.primary)

                                        Text(habit.criteria.summaryText)
                                            .font(.system(size: 12, weight: .medium))
                                            .foregroundStyle(Color.secondary)
                                            .lineLimit(1)
                                    }

                                    Spacer()

                                    VStack(alignment: .trailing, spacing: 8) {
                                        HStack(spacing: 4) {
                                            Circle()
                                                .fill(habit.opportunities.isEmpty ? Color.secondary : Color.green)
                                                .frame(width: 6, height: 6)

                                            Text(habit.openingsBadgeText)
                                                .font(.system(size: 11, weight: .bold))
                                                .foregroundStyle(habit.opportunities.isEmpty ? Color.secondary : Color.green)
                                        }
                                        .padding(.horizontal, 10)
                                        .padding(.vertical, 5)
                                        .background(
                                            habit.opportunities.isEmpty ? Color.gray.opacity(0.12) : Color.green.opacity(0.12)
                                        )
                                        .clipShape(Capsule())

                                        Image(systemName: "chevron.right")
                                            .font(.system(size: 12, weight: .bold))
                                            .foregroundStyle(Color.secondary.opacity(0.6))
                                    }
                                }
                                .padding(14)
                                .background(
                                    RoundedRectangle(cornerRadius: 22, style: .continuous)
                                        .fill(Color.white)
                                )
                                .overlay(
                                    RoundedRectangle(cornerRadius: 22, style: .continuous)
                                        .stroke(Color.softSkyAccent.opacity(0.1), lineWidth: 1)
                                )
                                .shadow(color: Color.black.opacity(0.03), radius: 8, x: 0, y: 4)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical)
            }
        }
    }

    private func binding(for habit: Habit) -> Binding<Habit> {
        guard let index = habits.firstIndex(where: { $0.id == habit.id }) else {
            fatalError("Habit not found")
        }
        return $habits[index]
    }
}

// MARK: - TAB 2: Schedule Tab View (7-Day Calendar)

struct ScheduleTabView: View {
    @Binding var habits: [Habit]
    @State private var selectedDay: String = "Tuesday"

    let days = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]

    var dayOpportunities: [(Habit, OpportunityWindow2)] {
        habits.flatMap { habit in
            habit.opportunities.filter { $0.dayOfWeek == selectedDay }.map { (habit, $0) }
        }
    }

    var body: some View {
        ZStack {
            // Subtle Light Blue Background Canvas
            Color.subtleLightBlueBg
                .ignoresSafeArea()

            VStack(spacing: 16) {
                // Horizontal Day Selector
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(days, id: \.self) { day in
                            let count = habits.flatMap(\.opportunities).filter { $0.dayOfWeek == day }.count
                            let isSelected = selectedDay == day

                            Button(action: { selectedDay = day }) {
                                VStack(spacing: 4) {
                                    Text(day.prefix(3).uppercased())
                                        .font(.system(size: 11, weight: .bold))
                                    Text("\(count) open")
                                        .font(.system(size: 10, weight: .medium))
                                        .opacity(0.85)
                                }
                                .padding(.horizontal, 16)
                                .padding(.vertical, 12)
                                .background(
                                    ZStack {
                                        if isSelected {
                                            LinearGradient(
                                                colors: [Color.softSkyAccent, Color.softCyanAccent],
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            )
                                        } else {
                                            Color.white
                                        }
                                    }
                                )
                                .foregroundStyle(isSelected ? Color.white : Color.primary)
                                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                                        .stroke(isSelected ? Color.clear : Color.softSkyAccent.opacity(0.12), lineWidth: 1)
                                )
                                .shadow(color: isSelected ? Color.softSkyAccent.opacity(0.3) : Color.black.opacity(0.02), radius: 6, x: 0, y: 3)
                            }
                        }
                    }
                    .padding(.horizontal)
                }

                ScrollView {
                    VStack(alignment: .leading, spacing: 18) {
                        // Weather Overview Card for Selected Day
                        HStack(spacing: 16) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("\(selectedDay) Forecast")
                                    .font(.system(size: 20, weight: .bold, design: .rounded))
                                    .foregroundStyle(Color.primary)
                                Text("\(dayOpportunities.count) activity windows meet your weather rules for \(selectedDay).")
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundStyle(Color.secondary)
                            }
                            Spacer()

                            ZStack {
                                Circle()
                                    .fill(dayOpportunities.isEmpty ? Color.gray.opacity(0.15) : Color.orange.opacity(0.15))
                                    .frame(width: 48, height: 48)
                                Image(systemName: dayOpportunities.isEmpty ? "cloud.rain.fill" : "sun.max.fill")
                                    .font(.system(size: 22, weight: .semibold))
                                    .foregroundStyle(dayOpportunities.isEmpty ? Color.gray : Color.orange)
                            }
                        }
                        .padding(18)
                        .background(
                            RoundedRectangle(cornerRadius: 22, style: .continuous)
                                .fill(Color.white)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 22, style: .continuous)
                                .stroke(Color.softSkyAccent.opacity(0.1), lineWidth: 1)
                        )
                        .shadow(color: Color.black.opacity(0.03), radius: 8, x: 0, y: 4)
                        .padding(.horizontal)

                        // Open Windows List
                        if dayOpportunities.isEmpty {
                            VStack(spacing: 14) {
                                ZStack {
                                    Circle()
                                        .fill(Color.softSkyAccent.opacity(0.12))
                                        .frame(width: 72, height: 72)
                                    Image(systemName: "cloud.sun.fill")
                                        .font(.system(size: 32))
                                        .foregroundStyle(Color.softSkyAccent)
                                }
                                Text("No Open Activity Windows")
                                    .font(.system(size: 17, weight: .bold))
                                    .foregroundStyle(Color.primary)
                                Text("Forecast weather on \(selectedDay) doesn't align with your saved routine criteria.")
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundStyle(Color.secondary)
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal, 32)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 40)
                        } else {
                            VStack(spacing: 14) {
                                ForEach(dayOpportunities, id: \.1.id) { habit, opp in
                                    NavigationLink(destination: ActivityDetailView(habit: binding(for: habit))) {
                                        VStack(alignment: .leading, spacing: 14) {
                                            HStack {
                                                HStack(spacing: 10) {
                                                    ZStack {
                                                        Circle()
                                                            .fill(habit.accentColor.opacity(0.15))
                                                            .frame(width: 36, height: 36)
                                                        Image(systemName: habit.iconName)
                                                            .font(.system(size: 16, weight: .bold))
                                                            .foregroundStyle(habit.accentColor)
                                                    }

                                                    Text(habit.name)
                                                        .font(.system(size: 17, weight: .bold))
                                                        .foregroundStyle(Color.primary)
                                                }

                                                Spacer()

                                                HStack(spacing: 4) {
                                                    Image(systemName: "checkmark.seal.fill")
                                                        .font(.system(size: 11))
                                                    Text("\(opp.matchScore)% Match")
                                                        .font(.system(size: 11, weight: .bold))
                                                }
                                                .foregroundStyle(Color.white)
                                                .padding(.horizontal, 10)
                                                .padding(.vertical, 5)
                                                .background(
                                                    LinearGradient(
                                                        colors: [Color(red: 0.16, green: 0.72, blue: 0.45), Color.green],
                                                        startPoint: .topLeading,
                                                        endPoint: .bottomTrailing
                                                    )
                                                )
                                                .clipShape(Capsule())
                                            }

                                            HStack(spacing: 14) {
                                                Label(opp.timeSlot, systemImage: "clock.fill")
                                                    .font(.system(size: 13, weight: .bold))
                                                    .foregroundStyle(Color.primary)
                                                Spacer()
                                                Text("\(Int(opp.temp))°F High")
                                                    .font(.system(size: 13, weight: .bold))
                                                    .foregroundStyle(Color.orange)
                                            }

                                            Divider()

                                            Text(opp.summary)
                                                .font(.system(size: 12, weight: .medium))
                                                .foregroundStyle(Color.secondary)
                                        }
                                        .padding(16)
                                        .background(
                                            RoundedRectangle(cornerRadius: 22, style: .continuous)
                                                .fill(Color.white)
                                        )
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 22, style: .continuous)
                                                .stroke(Color.softSkyAccent.opacity(0.1), lineWidth: 1)
                                        )
                                        .shadow(color: Color.black.opacity(0.03), radius: 8, x: 0, y: 4)
                                        .padding(.horizontal)
                                    }
                                    .buttonStyle(PlainButtonStyle())
                                }
                            }
                        }
                    }
                    .padding(.vertical)
                }
            }
            .padding(.top, 8)
        }
    }

    private func binding(for habit: Habit) -> Binding<Habit> {
        guard let index = habits.firstIndex(where: { $0.id == habit.id }) else {
            fatalError("Habit not found")
        }
        return $habits[index]
    }
}

// MARK: - TAB 3: App Settings Tab View

struct AppSettingsTabView: View {
    @ObservedObject var settings: AppSettings
    let habitsCount: Int

    @State private var showingAlertConfirmation = false

    var body: some View {
        Form {
            // App Engine Profile Header
            Section {
                HStack(spacing: 16) {
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [Color.softSkyAccent, Color.softCyanAccent],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 54, height: 54)
                            .shadow(color: Color.softSkyAccent.opacity(0.25), radius: 6, x: 0, y: 3)

                        Image(systemName: "bolt.horizontal.circle.fill")
                            .font(.system(size: 26))
                            .foregroundStyle(Color.white)
                    }

                    VStack(alignment: .leading, spacing: 3) {
                        Text("Weatherman Routine Radar")
                            .font(.system(size: 16, weight: .bold))
                        Text("Monitoring \(habitsCount) active outdoor routines")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundStyle(Color.secondary)
                    }
                }
                .padding(.vertical, 6)
            }

            // Sunday Digest & Notifications
            Section(header: Text("Forecast Scanning & Digest"), footer: Text("Every Sunday morning, Weatherman evaluates your outdoor activity rules against the coming 7-day forecast.")) {
                Toggle("Sunday Morning Digest", isOn: $settings.sundayDigestEnabled)
                    .tint(Color.softSkyAccent)

                if settings.sundayDigestEnabled {
                    DatePicker("Delivery Time", selection: $settings.digestDeliveryTime, displayedComponents: .hourAndMinute)
                }

                Toggle("Instant Opening Alerts", isOn: $settings.instantAlertsEnabled)
                    .tint(Color.softSkyAccent)

                Button(action: { showingAlertConfirmation = true }) {
                    HStack(spacing: 10) {
                        Image(systemName: "bell.badge.fill")
                            .foregroundStyle(Color.orange)
                        Text("Test Sunday Digest Push Notification")
                            .font(.system(size: 14, weight: .semibold))
                    }
                }
            }

            // Units & Frequency Settings
            Section(header: Text("Units & Sync Frequency")) {
                Picker("Temperature Unit", selection: $settings.temperatureUnit) {
                    Text("°F (Fahrenheit)").tag("°F (Fahrenheit)")
                    Text("°C (Celsius)").tag("°C (Celsius)")
                }

                Picker("Wind Speed Unit", selection: $settings.windSpeedUnit) {
                    Text("mph (Miles per Hour)").tag("mph")
                    Text("km/h (Kilometers per Hour)").tag("km/h")
                    Text("knots (Nautical Miles)").tag("knots")
                }

                Picker("Sync Interval", selection: $settings.forecastSyncInterval) {
                    Text("Every 1 Hour").tag("Every 1 Hour")
                    Text("Every 3 Hours").tag("Every 3 Hours")
                    Text("Daily at 6 AM").tag("Daily at 6 AM")
                }
            }

            // Location Settings
            Section(header: Text("Location Preferences")) {
                Toggle("Use GPS Location", isOn: $settings.useCurrentLocation)
                    .tint(Color.softSkyAccent)

                if !settings.useCurrentLocation {
                    HStack {
                        Text("Default City")
                        Spacer()
                        TextField("City Name", text: $settings.locationName)
                            .multilineTextAlignment(.trailing)
                            .foregroundStyle(Color.secondary)
                    }
                }
            }

            // Version Metadata
            Section(header: Text("About")) {
                HStack {
                    Text("Version")
                    Spacer()
                    Text("2.4.0 (Build 882)").foregroundStyle(Color.secondary)
                }
                HStack {
                    Text("Engine")
                    Spacer()
                    Text("HyperLocal Weather 3D").foregroundStyle(Color.secondary)
                }
            }
        }
        .alert("Digest Notification Triggered!", isPresented: $showingAlertConfirmation) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Simulated Sunday Digest: '8 prime activity windows found for this coming week!'")
        }
    }
}

// MARK: - Activity Detail Page (Pretty Activity View)

struct ActivityDetailView: View {
    @Binding var habit: Habit
    @State private var showingSettings = false

    var body: some View {
        ZStack {
            // Subtle Light Blue Background Canvas
            Color.subtleLightBlueBg
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 22) {
                    // Large Vibrant Hero Banner
                    VStack(spacing: 14) {
                        ZStack {
                            Circle()
                                .fill(Color.white.opacity(0.2))
                                .frame(width: 80, height: 80)

                            Image(systemName: habit.iconName)
                                .font(.system(size: 44, weight: .semibold))
                                .foregroundStyle(Color.white)
                        }
                        .padding(.top, 8)

                        Text(habit.name)
                            .font(.system(size: 32, weight: .bold, design: .rounded))
                            .foregroundStyle(Color.white)

                        HStack(spacing: 6) {
                            Image(systemName: "sparkles")
                            Text(habit.openingsBadgeText)
                        }
                        .font(.system(size: 13, weight: .bold))
                        .foregroundStyle(Color.white)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 6)
                        .background(Color.black.opacity(0.22))
                        .clipShape(Capsule())
                    }
                    .padding(26)
                    .frame(maxWidth: .infinity)
                    .background(
                        ZStack {
                            habit.accentGradient

                            Circle()
                                .fill(Color.white.opacity(0.12))
                                .frame(width: 180, height: 180)
                                .offset(x: 100, y: -50)
                                .blur(radius: 20)
                        }
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
                    .shadow(color: habit.accentColor.opacity(0.3), radius: 14, x: 0, y: 7)
                    .padding(.horizontal)

                    // Available Openings Section
                    VStack(alignment: .leading, spacing: 14) {
                        Text("Available Openings This Week")
                            .font(.system(size: 18, weight: .bold, design: .rounded))
                            .foregroundStyle(Color.primary)

                        if habit.opportunities.isEmpty {
                            VStack(spacing: 10) {
                                Image(systemName: "cloud.rain.fill")
                                    .font(.system(size: 32))
                                    .foregroundStyle(Color.secondary)
                                Text("No openings match your criteria this week.")
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundStyle(Color.secondary)
                                    .multilineTextAlignment(.center)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(24)
                            .background(
                                RoundedRectangle(cornerRadius: 22, style: .continuous)
                                    .fill(Color.white)
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 22, style: .continuous)
                                    .stroke(Color.softSkyAccent.opacity(0.1), lineWidth: 1)
                            )
                        } else {
                            ForEach(habit.opportunities) { opp in
                                VStack(alignment: .leading, spacing: 12) {
                                    HStack {
                                        Text("\(opp.dayOfWeek) • \(opp.timeSlot)")
                                            .font(.system(size: 16, weight: .bold))
                                        Spacer()
                                        HStack(spacing: 4) {
                                            Image(systemName: "checkmark.seal.fill")
                                                .font(.system(size: 11))
                                            Text("\(opp.matchScore)% Match")
                                                .font(.system(size: 11, weight: .bold))
                                        }
                                        .foregroundStyle(Color.white)
                                        .padding(.horizontal, 10)
                                        .padding(.vertical, 4)
                                        .background(Color.green)
                                        .clipShape(Capsule())
                                    }

                                    Divider()

                                    HStack(spacing: 16) {
                                        Label("\(Int(opp.temp))°F", systemImage: "thermometer.medium")
                                        Label("\(Int(opp.precipChance * 100))% Rain", systemImage: "cloud.rain.fill")
                                        Label("\(Int(opp.windSpeed)) mph", systemImage: "wind")
                                        if opp.uvIndex > 0 {
                                            Label("UV \(Int(opp.uvIndex))", systemImage: "sun.max.fill")
                                        }
                                    }
                                    .font(.system(size: 12, weight: .medium))
                                    .foregroundStyle(Color.secondary)

                                    Text(opp.summary)
                                        .font(.system(size: 12, weight: .medium))
                                        .foregroundStyle(Color.secondary)
                                }
                                .padding(16)
                                .background(
                                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                                        .fill(Color.white)
                                )
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                                        .stroke(Color.softSkyAccent.opacity(0.1), lineWidth: 1)
                                )
                                .shadow(color: Color.black.opacity(0.03), radius: 8, x: 0, y: 4)
                            }
                        }
                    }
                    .padding(.horizontal)

                    // Weather Requirements Summary Card
                    VStack(alignment: .leading, spacing: 14) {
                        HStack {
                            Text("Active Weather Requirements")
                                .font(.system(size: 18, weight: .bold, design: .rounded))
                            Spacer()
                            Button(action: { showingSettings = true }) {
                                HStack(spacing: 4) {
                                    Image(systemName: "slider.horizontal.3")
                                    Text("Edit Rules")
                                }
                                .font(.system(size: 12, weight: .bold))
                                .foregroundStyle(habit.accentColor)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 5)
                                .background(habit.accentColor.opacity(0.12))
                                .clipShape(Capsule())
                            }
                        }

                        VStack(alignment: .leading, spacing: 12) {
                            DetailCriteriaRow(label: "Preferred Time Window", value: habit.criteria.timeWindowString, icon: "clock.fill")
                            DetailCriteriaRow(label: "Min Temperature", value: habit.criteria.minTemp != nil ? "\(Int(habit.criteria.minTemp!))°F" : "No Min", icon: "thermometer.snowflake")
                            DetailCriteriaRow(label: "Rain Condition", value: habit.criteria.requireNoRain ? "No Rain Allowed" : (habit.criteria.maxPrecipChance != nil ? "≤ \(Int(habit.criteria.maxPrecipChance! * 100))%" : "Any Rain"), icon: "cloud.rain.fill")
                            DetailCriteriaRow(label: "Max Wind Speed", value: habit.criteria.maxWindSpeed != nil ? "≤ \(Int(habit.criteria.maxWindSpeed!)) mph" : "No Limit", icon: "wind")
                            DetailCriteriaRow(label: "Min UV Index", value: habit.criteria.minUVIndex != nil ? "≥ \(Int(habit.criteria.minUVIndex!))" : "No Limit", icon: "sun.max.fill")
                        }
                    }
                    .padding(18)
                    .background(
                        RoundedRectangle(cornerRadius: 22, style: .continuous)
                            .fill(Color.white)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 22, style: .continuous)
                            .stroke(Color.softSkyAccent.opacity(0.1), lineWidth: 1)
                    )
                    .shadow(color: Color.black.opacity(0.03), radius: 8, x: 0, y: 4)
                    .padding(.horizontal)
                }
                .padding(.vertical)
            }
        }
        .navigationTitle(habit.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button(action: { showingSettings = true }) {
                    Image(systemName: "slider.horizontal.3")
                }
            }
        }
        .sheet(isPresented: $showingSettings) {
            ActivitySettingsSheet(habit: $habit)
        }
    }
}

struct DetailCriteriaRow: View {
    let label: String
    let value: String
    let icon: String

    var body: some View {
        HStack {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.system(size: 13))
                    .foregroundStyle(Color.secondary)
                Text(label)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(Color.secondary)
            }
            Spacer()
            Text(value)
                .font(.system(size: 13, weight: .bold))
        }
    }
}

// MARK: - Activity Settings Sheet

struct ActivitySettingsSheet: View {
    @Binding var habit: Habit
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                Section("Activity Profile") {
                    TextField("Activity Name", text: $habit.name)
                }

                Section(header: Text("Preferred Time Window"), footer: Text("The scanner checks forecasts specifically during these hours.")) {
                    Stepper("Start Hour: \(formatHour(habit.criteria.preferredStartHour))", value: $habit.criteria.preferredStartHour, in: 0...23)
                    Stepper("End Hour: \(formatHour(habit.criteria.preferredEndHour))", value: $habit.criteria.preferredEndHour, in: 0...23)
                }

                Section(header: Text("Weather Requirements")) {
                    Toggle("Require No Rain", isOn: $habit.criteria.requireNoRain)
                        .tint(habit.accentColor)

                    if !habit.criteria.requireNoRain {
                        VStack(alignment: .leading) {
                            HStack {
                                Text("Max Rain Chance")
                                Spacer()
                                Text("\(Int((habit.criteria.maxPrecipChance ?? 0.2) * 100))%").bold()
                            }
                            Slider(value: Binding(
                                get: { habit.criteria.maxPrecipChance ?? 0.2 },
                                set: { habit.criteria.maxPrecipChance = $0 }
                            ), in: 0...1, step: 0.05)
                            .tint(habit.accentColor)
                        }
                    }

                    VStack(alignment: .leading) {
                        HStack {
                            Text("Minimum Temperature")
                            Spacer()
                            Text("\(Int(habit.criteria.minTemp ?? 60))°F").bold()
                        }
                        Slider(value: Binding(
                            get: { habit.criteria.minTemp ?? 60 },
                            set: { habit.criteria.minTemp = $0 }
                        ), in: 40...100, step: 1)
                        .tint(habit.accentColor)
                    }

                    VStack(alignment: .leading) {
                        HStack {
                            Text("Maximum Wind Speed")
                            Spacer()
                            Text("\(Int(habit.criteria.maxWindSpeed ?? 15)) mph").bold()
                        }
                        Slider(value: Binding(
                            get: { habit.criteria.maxWindSpeed ?? 15 },
                            set: { habit.criteria.maxWindSpeed = $0 }
                        ), in: 3...35, step: 1)
                        .tint(habit.accentColor)
                    }

                    VStack(alignment: .leading) {
                        HStack {
                            Text("Minimum UV Index")
                            Spacer()
                            Text("\(Int(habit.criteria.minUVIndex ?? 0))").bold()
                        }
                        Slider(value: Binding(
                            get: { habit.criteria.minUVIndex ?? 0 },
                            set: { habit.criteria.minUVIndex = $0 }
                        ), in: 0...11, step: 1)
                        .tint(habit.accentColor)
                    }
                }
            }
            .navigationTitle("Criteria Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }

    private func formatHour(_ hour: Int) -> String {
        let h = hour % 24
        let period = h >= 12 ? "PM" : "AM"
        let displayH = h % 12 == 0 ? 12 : h % 12
        return "\(displayH):00 \(period)"
    }
}

// MARK: - New Activity Sheet

struct NewActivitySheet: View {
    @Environment(\.dismiss) private var dismiss
    var onSave: (Habit) -> Void

    @State private var name: String = ""
    @State private var iconName: String = "figure.outdoor.cycle"
    @State private var colorName: String = "teal"
    @State private var requireNoRain: Bool = true
    @State private var maxPrecip: Double = 0.1
    @State private var minTemp: Double = 70
    @State private var maxWind: Double = 12
    @State private var minUV: Double = 4
    @State private var startHour: Int = 10
    @State private var endHour: Int = 16

    let icons = ["figure.run", "figure.water.fitness", "figure.volleyball", "figure.golf", "figure.outdoor.cycle", "figure.hiking", "figure.tennis", "moon.stars.fill"]
    let colors = ["teal", "orange", "purple", "green", "indigo", "blue"]

    var body: some View {
        NavigationStack {
            Form {
                Section("Activity Profile") {
                    TextField("Activity Name (e.g. Mountain Biking)", text: $name)

                    Picker("Icon", selection: $iconName) {
                        ForEach(icons, id: \.self) { icon in
                            Label(icon, systemImage: icon).tag(icon)
                        }
                    }

                    Picker("Accent Color", selection: $colorName) {
                        ForEach(colors, id: \.self) { color in
                            Text(color.capitalized).tag(color)
                        }
                    }
                }

                Section("Time & Weather Conditions") {
                    Stepper("Start Hour: \(startHour):00", value: $startHour, in: 0...23)
                    Stepper("End Hour: \(endHour):00", value: $endHour, in: 0...23)

                    Toggle("Require No Rain", isOn: $requireNoRain)
                        .tint(Color.softSkyAccent)

                    HStack {
                        Text("Min Temperature")
                        Spacer()
                        Text("\(Int(minTemp))°F").bold()
                    }
                    Slider(value: $minTemp, in: 40...100, step: 1)
                        .tint(Color.softSkyAccent)

                    HStack {
                        Text("Max Wind Speed")
                        Spacer()
                        Text("\(Int(maxWind)) mph").bold()
                    }
                    Slider(value: $maxWind, in: 3...35, step: 1)
                        .tint(Color.softSkyAccent)
                }
            }
            .navigationTitle("New Activity")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save Activity") { save() }
                        .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }

    private func save() {
        let now = Date()
        let cal = Calendar.current
        let criteria = WeatherCriteria2(
            minTemp: minTemp,
            maxTemp: 95,
            maxPrecipChance: requireNoRain ? 0 : maxPrecip,
            requireNoRain: requireNoRain,
            maxWindSpeed: maxWind,
            minUVIndex: minUV,
            preferredStartHour: startHour,
            preferredEndHour: endHour
        )
        let sampleOpp = OpportunityWindow2(
            date: cal.date(byAdding: .day, value: 3, to: now)!,
            dayOfWeek: "Thursday",
            timeSlot: "\(startHour):00 PM - \(endHour):00 PM",
            matchScore: 96,
            temp: minTemp + 5,
            precipChance: 0.0,
            windSpeed: maxWind - 4,
            uvIndex: minUV,
            summary: "\(Int(minTemp + 5))°F • Favorable Weather Window"
        )
        let newHabit = Habit(
            name: name,
            iconName: iconName,
            colorName: colorName,
            criteria: criteria,
            opportunities: [sampleOpp]
        )
        onSave(newHabit)
        dismiss()
    }
}
