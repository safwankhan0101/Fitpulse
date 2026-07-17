

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    
    var body: some View {

        NavigationStack {

            ScrollView(showsIndicators: false) {

                VStack(alignment: .leading, spacing: 18) {

                    // MARK: - Header

                    HomeHeader(
                        userName: viewModel.userName,
                        profileImageURL: viewModel.profileImageURL
                    )

                    // MARK: - Today's Overview

                    Text("Today's Overview")
                        .font(.headline)

                    LazyVGrid(
                        columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ],
                        spacing: 16
                    ) {

                        OverviewCard(
                            title: "Calories",
                            value: "\(viewModel.calories)",
                            subtitle: "/\(viewModel.calorieGoal) kcal",
                            color: .orange,
                            icon: "flame.fill"
                        )
                        OverviewCard(
                            title: "Workout",
                            value: "\(viewModel.workoutMinutes)",
                            subtitle: "/\(viewModel.workoutGoal) min",
                            color: .blue,
                            icon: "clock.fill"
                        )

                        OverviewCard(
                            title: "Water",
                            value: "\(viewModel.water)",
                            subtitle: "/\(viewModel.waterGoal) L",
                            color: .cyan,
                            icon: "drop.fill"
                        )

                        OverviewCard(
                            title: "Steps",
                            value: "\(viewModel.steps)",
                            subtitle: "steps",
                            color: .green,
                            icon: "figure.walk"
                        )
                    }

                    // MARK: - Today's Workout
                    Text("Today's Workout")
                        .font(.title2.bold())
                        .padding(.top, 8)
                    WorkoutCard(
                        title: viewModel.workoutTitle,
                        level: viewModel.workoutLevel,
                        duration: viewModel.workoutDuration,
                        imageName: viewModel.workoutImage
                    ) {

                        print("Start Workout")

                    }

                    // MARK: - Progress Overview

                    ProgressChart(
                        values: viewModel.progressData
                    )

                }
                .padding(.horizontal, 20)
                .padding(.top, 20)
                .padding(.bottom, 30)

            }
            .background(Color.white)
            .navigationBarHidden(true)
            .onAppear {

                viewModel.loadGoals()
                 viewModel.loadCurrentUser()

            }

        }

    }

}

#Preview {

    HomeView()

}
