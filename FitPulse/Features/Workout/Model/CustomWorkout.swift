//
//  CustomWorkout.swift
//  FitPulse
//
//  Created by Apple Orchard on 13/07/2026.
//


import Foundation



struct CustomWorkout: Identifiable, Codable {

    let id: UUID

    var name: String

    var exercises: [WorkoutExercise]

    var createdAt: Date

    init(
        id: UUID = UUID(),
        name: String,
        exercises: [WorkoutExercise],
        createdAt: Date = Date()
    ) {

        self.id = id
        self.name = name
        self.exercises = exercises
        self.createdAt = createdAt

    }

}
