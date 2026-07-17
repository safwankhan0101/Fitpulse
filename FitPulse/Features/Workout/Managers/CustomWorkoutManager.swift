//
//  CustomWorkoutManager.swift
//  FitPulse
//
//  Created by Apple Orchard on 13/07/2026.
//

import Foundation
import SwiftUI
import Combine

final class CustomWorkoutManager: ObservableObject {

    static let shared = CustomWorkoutManager()

    @Published var workouts: [CustomWorkout] = []

    private let key = "custom_workouts"

    private init() {

        load()

    }

    // MARK: Save Workout

    func saveWorkout(_ workout: CustomWorkout) {

        workouts.append(workout)

        print("Workout Saved")
        print("Total Workouts:", workouts.count)

        save()

    }

    // MARK: Delete Workout

    func delete(at offsets: IndexSet) {

        workouts.remove(atOffsets: offsets)

        save()

    }

    // MARK: Update Workout

    func updateWorkout(_ workout: CustomWorkout) {

        guard let index = workouts.firstIndex(where: {

            $0.id == workout.id

        }) else {

            return

        }

        workouts[index] = workout

        save()

    }

    // MARK: Remove Workout

    func removeWorkout(_ workout: CustomWorkout) {

        workouts.removeAll {

            $0.id == workout.id

        }

        save()

    }

    // MARK: Save to UserDefaults

    private func save() {

        do {

            let data = try JSONEncoder().encode(workouts)

            UserDefaults.standard.set(data, forKey: key)

            print("Saved to UserDefaults")

        } catch {

            print("Encoding Error:", error)

        }

    }

    // MARK: Load

    private func load() {

        guard

            let data = UserDefaults.standard.data(forKey: key),

            let workouts = try? JSONDecoder().decode(
                [CustomWorkout].self,
                from: data
            )

        else {

            return

        }

        self.workouts = workouts

    }

}
