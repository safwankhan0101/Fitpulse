//
//  CreateWorkoutView.swift
//  FitPulse
//
//  Created by Apple Orchard on 13/07/2026.
//

import SwiftUI

struct CreateWorkoutView: View {

    @Environment(\.dismiss) private var dismiss

    @State private var workoutName = ""

    @State private var selectedExercises: [WorkoutExercise] = []

    @ObservedObject
    private var manager = CustomWorkoutManager.shared

    var body: some View {

        VStack(spacing: 0) {
            
            ScrollView {

                VStack(alignment: .leading, spacing: 24) {

                    Text("Workout Name")
                        .font(.headline)

                    TextField(
                        "Morning Workout",
                        text: $workoutName
                    )
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                    Text("Select Exercises")
                        .font(.title2.bold())

                    ForEach(WorkoutData.exercises) { exercise in

                        WorkoutExerciseRow(
                            exercise: exercise,
                            isSelected: selectedExercises.contains {
                                $0.id == exercise.id
                            }
                        ) {

                            if selectedExercises.contains(where: {
                                $0.id == exercise.id
                            }) {

                                selectedExercises.removeAll {
                                    $0.id == exercise.id
                                }

                            } else {

                                selectedExercises.append(exercise)

                            }

                        }

                    }

                }
                .padding()

            }

            Divider()

            Button {

                let name = workoutName.trimmingCharacters(in: .whitespacesAndNewlines)

                let finalName = name.isEmpty ? "My Workout" : name

                guard !selectedExercises.isEmpty else { return }

                let workout = CustomWorkout(
                    name: finalName,
                    exercises: selectedExercises
                )

                manager.saveWorkout(workout)

                dismiss()
            } label: {

                Text("SAVE WORKOUT")
                    .font(.headline.bold())
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .clipShape(Capsule())
                    .padding()

            }
            .background(.ultraThinMaterial)

        }
        .navigationTitle("Create Workout")
       

    }

}

#Preview {

    NavigationStack {

        CreateWorkoutView()

    }

}
