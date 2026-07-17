//
//  WorkoutExercise.swift
//  FitPulse
//

import Foundation

struct WorkoutExercise: Identifiable, Hashable {

    let id = UUID()

    let name: String

    let image: String

    let bodyPart: String

    let muscle: String

    let equipment: String

    let difficulty: Difficulty

    let calories: Int

    let duration: Int

    let instructions: [String]

    let category: WorkoutCategory

}

enum Difficulty: String, CaseIterable {

    case beginner = "Beginner"
    case intermediate = "Intermediate"
    case advanced = "Advanced"

}

enum WorkoutCategory: String, CaseIterable, Identifiable {

    case all = "All"
    case chest = "Chest"
    case back = "Back"
    case shoulders = "Shoulders"
    case biceps = "Biceps"
    case triceps = "Triceps"
    case legs = "Legs"
    case abs = "Abs"
    case cardio = "Cardio"
    case yoga = "Yoga"
    case fullBody = "Full Body"

    var id: String { rawValue }

}