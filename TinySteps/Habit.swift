import Foundation

struct Habit: Identifiable, Codable, Equatable {
    let id: UUID
    var title: String
    var createdAt: Date
    var completedDates: Set<String>

    init(id: UUID = UUID(), title: String, createdAt: Date = Date(), completedDates: Set<String> = []) {
        self.id = id
        self.title = title
        self.createdAt = createdAt
        self.completedDates = completedDates
    }

    func isComplete(on date: Date = Date()) -> Bool {
        completedDates.contains(Self.key(for: date))
    }

    func currentStreak(on date: Date = Date()) -> Int {
        var streak = 0
        var day = Calendar.current.startOfDay(for: date)

        while completedDates.contains(Self.key(for: day)) {
            streak += 1

            guard let previousDay = Calendar.current.date(byAdding: .day, value: -1, to: day) else {
                break
            }

            day = previousDay
        }

        return streak
    }

    static func key(for date: Date) -> String {
        let formatter = DateFormatter()
        formatter.calendar = Calendar.current
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: date)
    }
}
