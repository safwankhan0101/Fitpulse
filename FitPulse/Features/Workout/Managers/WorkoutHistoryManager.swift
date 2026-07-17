




import Foundation
import Combine
import SwiftUI


final class WorkoutHistoryManager: ObservableObject {

    static let shared = WorkoutHistoryManager()

    @Published var history: [WorkoutHistory] = []

    private let key = "workout_history"

    private init() {

        load()

    }

    func saveWorkout(_ workout: WorkoutHistory) {

        history.insert(workout, at: 0)

        save()

    }

    func delete(at offsets: IndexSet) {

        history.remove(atOffsets: offsets)

        save()

    }

    func clearAll() {

        history.removeAll()

        save()

    }

    private func save() {

        if let data = try? JSONEncoder().encode(history) {

            UserDefaults.standard.set(data, forKey: key)

        }

    }

    private func load() {

        guard
            let data = UserDefaults.standard.data(forKey: key),
            let workouts = try? JSONDecoder().decode([WorkoutHistory].self, from: data)
        else {

            return

        }

        history = workouts

    }

}
