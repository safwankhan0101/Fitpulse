//
//  CustomWorkoutView.swift
//  FitPulse
//
//  Created by Apple Orchard on 13/07/2026.
//
import SwiftUI

struct CustomWorkoutView: View {

    @ObservedObject
    private var manager = CustomWorkoutManager.shared

    var body: some View {

        List {

            Section {

                NavigationLink {

                    CreateWorkoutView()

                } label: {

                    Label(
                        "Create New Workout",
                        systemImage: "plus.circle.fill"
                    )
                    .font(.headline)

                }

            }

            Section("My Workouts") {

                ForEach(manager.workouts) { workout in

                    NavigationLink {

                        WorkoutSessionView(
                            exercises: workout.exercises
                        )

                    } label: {

                        VStack(alignment: .leading, spacing: 8) {

                            Text(workout.name)
                                .font(.headline)

                            Text(
                                "\(workout.exercises.count) Exercises"
                            )
                            .foregroundStyle(.secondary)

                        }

                    }

                }
                .onDelete(perform: manager.delete)

            }

        }
        .navigationTitle("Custom Workouts")

    }

}

#Preview {

    NavigationStack {

        CustomWorkoutView()

    }

}
