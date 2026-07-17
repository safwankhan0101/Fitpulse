//
//  WorkoutStatisticsViewModel.swift
//  FitPulse
//
//  Created by Apple Orchard on 13/07/2026.
//
import Foundation
import Combine


@MainActor
final class WorkoutStatisticsViewModel: ObservableObject {

    @Published private(set) var history: [WorkoutHistory] = []

    private var cancellables = Set<AnyCancellable>()

    init() {

        WorkoutHistoryManager.shared.$history
            .receive(on: DispatchQueue.main)
            .sink { [weak self] workouts in

                self?.history = workouts

            }
            .store(in: &cancellables)

    }

    var totalWorkouts: Int {

        history.count

    }

    var totalCalories: Int {

        history.reduce(0) { $0 + $1.calories }

    }

    var totalMinutes: Int {

        history.reduce(0) { $0 + $1.duration }

    }

    var currentStreak: Int {

        history.count

    }

    var longestStreak: Int {

        history.count

    }

}
