//
//  HomeViewModel.swift
//  FitPulse
//

import Foundation
import Combine
import FirebaseAuth

@MainActor
final class HomeViewModel: ObservableObject {

    // MARK: - User
    private let goalManager = GoalManager.shared
    @Published var user: UserModel?

    @Published var userName = "User"

    @Published var profileImageURL = ""

    // MARK: - Overview

    @Published var calories = 450
    @Published var calorieGoal = 2000

    @Published var workoutMinutes = 35
    @Published var workoutGoal = 60

    @Published var water = 1.5
    @Published var waterGoal = 2.5

    @Published var steps = 6243
    @Published var stepsGoal = 10000
    // MARK: - Workout

    @Published var workoutTitle = "Chest & Triceps"
    @Published var workoutLevel = "Intermediate"
    @Published var workoutDuration = "45 min"
    @Published var workoutImage = "workout_banner"

    // MARK: - Progress

    @Published var progressData: [CGFloat] = [
        32,58,28,42,36,72,90
    ]

}
extension HomeViewModel {

    func loadCurrentUser() {
        
        let goal = goalManager.goal

        calorieGoal = goal.calorieGoal
        workoutGoal = goal.workoutGoal
        waterGoal = goal.waterGoal
        stepsGoal = goal.stepsGoal
        
        guard let uid = Auth.auth().currentUser?.uid else {

            return

        }

        Task {

            do {

                let user = try await FirestoreService.shared.getUser(
                    userId: uid
                )

                self.user = user

                self.userName = user.fullName

                self.profileImageURL = user.photoURL

            } catch {

                print(error.localizedDescription)

            }

        }

    }
    func loadGoals() {

        let goal = goalManager.goal

        calorieGoal = goal.calorieGoal
        workoutGoal = goal.workoutGoal
        waterGoal = goal.waterGoal
        stepsGoal = goal.stepsGoal

    }

}
