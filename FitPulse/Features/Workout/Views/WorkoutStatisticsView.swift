//
//  WorkoutStatisticsView.swift
//  FitPulse
//
//  Created by Apple Orchard on 13/07/2026.
//

import SwiftUI

struct WorkoutStatisticsView: View {

    @StateObject
    private var viewModel = WorkoutStatisticsViewModel()

    var body: some View {

        ScrollView {

            VStack(spacing: 20) {

                Text("Workout Statistics")
                    .font(.largeTitle.bold())

                LazyVGrid(
                    columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ],
                    spacing: 16
                ) {

                    StatisticCard(
                        title: "Workouts",
                        value: "\(viewModel.totalWorkouts)",
                        color: .green,
                        icon: "figure.run"
                    )

                    StatisticCard(
                        title: "Calories",
                        value: "\(viewModel.totalCalories)",
                        color: .orange,
                        icon: "flame.fill"
                    )

                    StatisticCard(
                        title: "Minutes",
                        value: "\(viewModel.totalMinutes)",
                        color: .blue,
                        icon: "clock.fill"
                    )

                    StatisticCard(
                        title: "Current Streak",
                        value: "\(viewModel.currentStreak)",
                        color: .purple,
                        icon: "bolt.fill"
                    )

                    StatisticCard(
                        title: "Longest Streak",
                        value: "\(viewModel.longestStreak)",
                        color: .pink,
                        icon: "trophy.fill"
                    )

                }

                Divider()
                    .padding(.vertical)

                Text("Weekly Activity")
                    .font(.title2.bold())

                WeeklyChartView()

            }
            .padding()

        }

    }

}

#Preview {

    WorkoutStatisticsView()

}
