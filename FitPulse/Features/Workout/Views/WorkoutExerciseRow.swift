//
//  WorkoutExerciseRow.swift
//  FitPulse
//
//  Created by Apple Orchard on 13/07/2026.
//

import SwiftUI

struct WorkoutExerciseRow: View {

    let exercise: WorkoutExercise

    let isSelected: Bool

    var action: (() -> Void)?

    var body: some View {

        Button {

            action?()

        } label: {

            HStack(spacing: 16) {

                Image(exercise.image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 70, height: 70)
                    .clipShape(RoundedRectangle(cornerRadius: 14))

                VStack(alignment: .leading, spacing: 6) {

                    Text(exercise.name)
                        .font(.headline)

                    Text(exercise.muscle)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Text(exercise.equipment)
                        .font(.caption)
                        .foregroundStyle(.gray)

                }

                Spacer()

                Image(systemName:

                        isSelected

                      ? "checkmark.circle.fill"

                      : "circle")

                    .font(.title2)

                    .foregroundStyle(

                        isSelected

                        ? .green

                        : .gray

                    )

            }
            .padding()

            .background(Color.white)

            .clipShape(RoundedRectangle(cornerRadius: 20))

            .shadow(

                color: .black.opacity(0.05),

                radius: 6

            )

        }
        .buttonStyle(.plain)

    }

}

#Preview {

    WorkoutExerciseRow(

        exercise: WorkoutData.exercises.first!,

        isSelected: true

    )

}
