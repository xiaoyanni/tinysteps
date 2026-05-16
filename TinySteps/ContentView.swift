import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var store: HabitStore
    @State private var editingHabit: Habit?
    @State private var editingTitle = ""

    var body: some View {
        NavigationView {
            VStack(spacing: 18) {
                progressHeader
                habitList
            }
            .padding(.horizontal, 18)
            .padding(.bottom, 18)
            .background(mindfulBackground)
            .navigationBarHidden(true)
        }
        .navigationViewStyle(StackNavigationViewStyle())
        .sheet(item: $editingHabit) { habit in
            editStepView(for: habit)
        }
    }

    private var progressHeader: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(dailyEncouragement)
                .font(.title2.weight(.bold))
                .foregroundColor(Color(red: 0.18, green: 0.31, blue: 0.25))
                .fixedSize(horizontal: false, vertical: true)

            Text("Today's steps")
                .font(.headline)
                .foregroundColor(Color(red: 0.36, green: 0.43, blue: 0.38))

            HStack(alignment: .firstTextBaseline) {
                Text("\(store.completedTodayCount)")
                    .font(.system(size: 48, weight: .bold, design: .rounded))
                    .foregroundColor(Color(red: 0.18, green: 0.31, blue: 0.25))
                Text("of \(store.habits.count) done")
                    .font(.title3.weight(.semibold))
                    .foregroundColor(Color(red: 0.45, green: 0.52, blue: 0.48))
            }

            ProgressView(value: Double(store.completedTodayCount), total: Double(max(store.habits.count, 1)))
                .accentColor(Color(red: 0.32, green: 0.58, blue: 0.41))
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color.white.opacity(0.78))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(Color.white.opacity(0.72), lineWidth: 1)
        )
        .shadow(color: Color(red: 0.42, green: 0.50, blue: 0.46).opacity(0.12), radius: 18, x: 0, y: 8)
    }

    private var habitList: some View {
        VStack(spacing: 12) {
            ForEach(store.habits) { habit in
                HStack(spacing: 16) {
                    Image(systemName: habit.isComplete() ? "checkmark.circle.fill" : "circle")
                        .font(.system(size: 32, weight: .semibold))
                        .foregroundColor(habit.isComplete() ? Color(red: 0.28, green: 0.56, blue: 0.38) : Color(red: 0.62, green: 0.67, blue: 0.62))

                    VStack(alignment: .leading, spacing: 6) {
                        Text(habit.title)
                            .font(.title3.weight(.semibold))
                            .foregroundColor(Color(red: 0.20, green: 0.27, blue: 0.24))
                            .strikethrough(habit.isComplete(), color: Color(red: 0.62, green: 0.67, blue: 0.62))

                        Text(streakText(for: habit))
                            .font(.subheadline.weight(.semibold))
                            .foregroundColor(habit.currentStreak() > 0 ? Color(red: 0.28, green: 0.56, blue: 0.38) : Color(red: 0.58, green: 0.64, blue: 0.59))
                    }

                    Spacer()

                    Button(action: { startEditing(habit) }) {
                        Image(systemName: "pencil.circle.fill")
                            .font(.system(size: 30, weight: .semibold))
                            .foregroundColor(Color(red: 0.50, green: 0.55, blue: 0.76))
                    }
                    .accessibilityLabel("Edit step")
                    .buttonStyle(BorderlessButtonStyle())
                }
                .contentShape(Rectangle())
                .padding(.vertical, 18)
                .padding(.horizontal, 16)
                .background(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(Color.white.opacity(0.82))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .stroke(Color.white.opacity(0.78), lineWidth: 1)
                )
                .shadow(color: Color(red: 0.42, green: 0.50, blue: 0.46).opacity(0.10), radius: 14, x: 0, y: 6)
                .onTapGesture {
                    store.toggle(habit)
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }

    private var mindfulBackground: some View {
        LinearGradient(
            gradient: Gradient(colors: [
                Color(red: 0.92, green: 0.97, blue: 0.91),
                Color(red: 0.98, green: 0.94, blue: 0.86),
                Color(red: 0.90, green: 0.94, blue: 0.98)
            ]),
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }

    private var dailyEncouragement: String {
        let messages = [
            "A gentle start is enough.",
            "Small steps count today.",
            "You are allowed to begin softly.",
            "One calm moment can change the day.",
            "Today can be lighter.",
            "Breathe, then take one step.",
            "You are building something kind.",
            "A little progress is still progress.",
            "Give yourself a quiet win.",
            "There is good here to notice."
        ]

        let day = Calendar.current.ordinality(of: .day, in: .era, for: Date()) ?? 0
        return messages[day % messages.count]
    }

    private func streakText(for habit: Habit) -> String {
        let streak = habit.currentStreak()

        if streak == 1 {
            return "1 day streak"
        }

        return "\(streak) day streak"
    }

    private func startEditing(_ habit: Habit) {
        editingTitle = habit.title
        editingHabit = habit
    }

    private func saveEditedStep(_ habit: Habit) {
        store.updateTitle(for: habit, title: editingTitle)
        editingHabit = nil
    }

    private func editStepView(for habit: Habit) -> some View {
        NavigationView {
            Form {
                TextField("Step name", text: $editingTitle)
                    .submitLabel(.done)
                    .onSubmit {
                        saveEditedStep(habit)
                    }
            }
            .navigationTitle("Edit Step")
            .navigationBarItems(
                leading: Button("Cancel") {
                    editingHabit = nil
                },
                trailing: Button("Save") {
                    saveEditedStep(habit)
                }
                .disabled(editingTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            )
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environmentObject(HabitStore())
    }
}
