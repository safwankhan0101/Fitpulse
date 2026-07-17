//
//  WorkoutHistory.swift
//  FitPulse
//

import Foundation

struct WorkoutHistory: Identifiable, Codable {

    let id: UUID
    let workoutName: String
    let date: Date
    let calories: Int
    let duration: Int
    let exercises: Int

    init(
        workoutName: String,
        calories: Int,
        duration: Int,
        exercises: Int
    ) {

        self.id = UUID()
        self.workoutName = workoutName
        self.date = Date()
        self.calories = calories
        self.duration = duration
        self.exercises = exercises

    }

}
