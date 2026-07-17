
//
//  GoalsView.swift
//  FitPulse
//

import SwiftUI

struct GoalsView: View {

    @Environment(\.dismiss) private var dismiss

    @StateObject
    private var viewModel = GoalViewModel()

    var body: some View {

        Form {

            Section("Daily Goals") {

                TextField(
                    "Calories Goal",
                    text: $viewModel.calorieGoal
                )
                .keyboardType(.numberPad)

                TextField(
                    "Workout Minutes",
                    text: $viewModel.workoutGoal
                )
                .keyboardType(.numberPad)

                TextField(
                    "Water (Liters)",
                    text: $viewModel.waterGoal
                )
                .keyboardType(.decimalPad)

                TextField(
                    "Steps Goal",
                    text: $viewModel.stepsGoal
                )
                .keyboardType(.numberPad)

            }

        }
        .navigationTitle("Goals")
        .toolbar {

            ToolbarItem(placement: .topBarTrailing) {

                Button("Save") {

                    viewModel.save()

                    dismiss()

                }

            }

        }

    }

}

#Preview {

    NavigationStack {

        GoalsView()

    }

}
