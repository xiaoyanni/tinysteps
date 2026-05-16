import Foundation

final class HabitStore: ObservableObject {
    @Published private(set) var habits: [Habit] = [] {
        didSet {
            save()
        }
    }

    private let storageKey = "tinySteps.habits"
    private let originalDefaultTitles = [
        "Drink water",
        "Take a short walk",
        "Write one sentence",
        "Jog / walk (15 min)",
        "Recall 1 thing to be grateful for"
    ]
    private let defaultTitles = [
        "Jog / walk 15 min",
        "10 deep breaths",
        "1 grateful thing"
    ]

    init() {
        load()
        normalizeSteps()
    }

    var completedTodayCount: Int {
        habits.filter { $0.isComplete() }.count
    }

    func updateTitle(for habit: Habit, title: String) {
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmedTitle.isEmpty == false else { return }
        guard let index = habits.firstIndex(where: { $0.id == habit.id }) else { return }
        habits[index].title = trimmedTitle
    }


    func toggle(_ habit: Habit) {
        guard let index = habits.firstIndex(where: { $0.id == habit.id }) else { return }
        let todayKey = Habit.key(for: Date())

        if habits[index].completedDates.contains(todayKey) {
            habits[index].completedDates.remove(todayKey)
        } else {
            habits[index].completedDates.insert(todayKey)
        }
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return }
        habits = (try? JSONDecoder().decode([Habit].self, from: data)) ?? []
    }

    private func normalizeSteps() {
        if habits.count > defaultTitles.count {
            habits = Array(habits.prefix(defaultTitles.count))
        }

        while habits.count < defaultTitles.count {
            habits.append(Habit(title: defaultTitles[habits.count]))
        }

        for index in habits.indices where originalDefaultTitles.contains(habits[index].title) {
            habits[index].title = defaultTitles[index]
        }
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(habits) else { return }
        UserDefaults.standard.set(data, forKey: storageKey)
    }
}
