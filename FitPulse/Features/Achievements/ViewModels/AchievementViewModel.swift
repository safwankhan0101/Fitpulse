
//  AchievementViewModel.swift
//  FitPulse
//

import Foundation
import Combine

@MainActor
final class AchievementViewModel: ObservableObject {

    @Published var achievements: [Achievement] = []

    init() {

        loadAchievements()

    }

    func loadAchievements() {

        let history = WorkoutHistoryManager.shared.history

        let totalWorkouts = history.count

        let totalCalories = history.reduce(0) {

            $0 + $1.calories

        }

        achievements = [

            Achievement(

                title: "First Workout",

                description: "Complete your first workout.",

                icon: "figure.run",

                color: "green",

                isUnlocked: totalWorkouts >= 1

            ),

            Achievement(

                title: "10 Workouts",

                description: "Finish 10 workouts.",

                icon: "flame.fill",

                color: "orange",

                isUnlocked: totalWorkouts >= 10

            ),

            Achievement(

                title: "25 Workouts",

                description: "Complete 25 workouts.",

                icon: "bolt.fill",

                color: "yellow",

                isUnlocked: totalWorkouts >= 25

            ),

            Achievement(

                title: "50 Workouts",

                description: "Workout 50 times.",

                icon: "star.fill",

                color: "purple",

                isUnlocked: totalWorkouts >= 50

            ),

            Achievement(

                title: "100 Workouts",

                description: "Reach 100 workouts.",

                icon: "crown.fill",

                color: "pink",

                isUnlocked: totalWorkouts >= 100

            ),

            Achievement(

                title: "1000 Calories",

                description: "Burn 1000 calories.",

                icon: "flame.circle.fill",

                color: "red",

                isUnlocked: totalCalories >= 1000

            )

        ]

    }

}
