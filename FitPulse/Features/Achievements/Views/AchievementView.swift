
//  AchievementView.swift
//  FitPulse
//

import SwiftUI

struct AchievementView: View {

    @StateObject

    private var viewModel = AchievementViewModel()

    var body: some View {

        ScrollView {

            LazyVStack(

                spacing: 16

            ) {

                ForEach(

                    viewModel.achievements

                ) { achievement in

                    AchievementCard(

                        achievement: achievement

                    )

                }

            }
            .padding()

        }
        .navigationTitle("Achievements")

        .onAppear {

            viewModel.loadAchievements()

        }

    }

}

#Preview {

    NavigationStack {

        AchievementView()

    }

}
