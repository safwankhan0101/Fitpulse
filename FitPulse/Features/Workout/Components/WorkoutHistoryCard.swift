//
//  WorkoutHistoryCard.swift
//  FitPulse
//

import SwiftUI

struct WorkoutHistoryCard: View {

    let workout: WorkoutHistory

    var body: some View {

        HStack {

            Image(systemName: "figure.strengthtraining.traditional")
                .font(.title2)
                .foregroundStyle(.green)

            VStack(alignment: .leading, spacing: 6) {

                Text(workout.workoutName)
                    .font(.headline)

                Text(workout.date.formatted(date: .abbreviated, time: .shortened))
                    .font(.caption)
                    .foregroundStyle(.secondary)

            }

            Spacer()

            VStack(alignment: .trailing, spacing: 6) {

                Text("\(workout.calories) kcal")
                    .foregroundStyle(.orange)

                Text("\(workout.duration) min")
                    .foregroundStyle(.green)

            }

        }
        .padding()
        .background(Color.gray.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 20))

    }

}

#Preview {

    WorkoutHistoryCard(
        workout: WorkoutHistory(
            workoutName: "Chest Workout",
            calories: 320,
            duration: 25,
            exercises: 6
        )
    )

}
