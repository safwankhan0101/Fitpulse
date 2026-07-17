//
//  GoalViewModel.swift
//  FitPulse
//

import Foundation
import Combine

@MainActor
final class GoalViewModel: ObservableObject {

    @Published var calorieGoal = ""

    @Published var workoutGoal = ""

    @Published var waterGoal = ""

    @Published var stepsGoal = ""

    private let manager = GoalManager.shared

    init() {

        load()

    }

    func load() {

        let goal = manager.goal

        calorieGoal = "\(goal.calorieGoal)"
        workoutGoal = "\(goal.workoutGoal)"
        waterGoal = "\(goal.waterGoal)"
        stepsGoal = "\(goal.stepsGoal)"

    }

    func save() {

        let goal = Goal(

            calorieGoal: Int(calorieGoal) ?? 2500,

            workoutGoal: Int(workoutGoal) ?? 45,

            waterGoal: Double(waterGoal) ?? 2.5,

            stepsGoal: Int(stepsGoal) ?? 10000

        )

        manager.save(goal)

    }

}
