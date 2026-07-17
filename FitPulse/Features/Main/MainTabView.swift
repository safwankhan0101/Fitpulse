//


import SwiftUI

struct MainTabView: View {

    var body: some View {

        TabView {

            HomeView()
                .tabItem {

                    Label(
                        "Home",
                        systemImage: "house.fill"
                    )

                }

            WorkoutView()
                .tabItem {

                    Label(
                        "Workout",
                        systemImage: "figure.strengthtraining.traditional"
                    )

                }
            WorkoutStatisticsView()
                .tabItem {

                    Label(
                        "Stats",
                        systemImage: "chart.bar.fill"
                    )

                }
            NutritionView()
                .tabItem {

                    Label(
                        "Nutrition",
                        systemImage: "leaf.fill"
                    )

                }            

            ProfileView()
                .tabItem {

                    Label(
                        "Profile",
                        systemImage: "person.fill"
                    )

                }

        }
        .tint(.green)

    }

}

#Preview {

    MainTabView()

}
