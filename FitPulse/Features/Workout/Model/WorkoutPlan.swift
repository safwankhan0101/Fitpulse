//
//  WorkoutPlan.swift
//  FitPulse
//
//  Created by Apple Orchard on 13/07/2026.
//

import Foundation


struct WorkoutPlan: Identifiable {

    let id = UUID()

    let name: String
    let description: String
    let image: String

    let duration: Int

    let difficulty: Difficulty

    let exercises: [WorkoutExercise]

}
