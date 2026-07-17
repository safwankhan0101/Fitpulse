///
//  Goal.swift
//  FitPulse
//

import Foundation

struct Goal: Codable {

    var calorieGoal: Int

    var workoutGoal: Int

    var waterGoal: Double

    var stepsGoal: Int

    static let `default` = Goal(
        calorieGoal: 2500,
        workoutGoal: 45,
        waterGoal: 2.5,
        stepsGoal: 10000
    )

}
