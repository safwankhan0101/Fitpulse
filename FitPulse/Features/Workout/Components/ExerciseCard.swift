//
//  ExerciseCard.swift
//  FitPulse
//

import SwiftUI

struct ExerciseCard: View {

    let exercise: WorkoutExercise
    var favoriteAction: (() -> Void)? = nil

    var body: some View {

        
        
        HStack(spacing: 16) {

            //------------------------------------------------
            // Exercise Image
            //------------------------------------------------

            Image(exercise.image)
                .resizable()
                .scaledToFill()
                .frame(width: 90, height: 90)
                .clipShape(RoundedRectangle(cornerRadius: 16))

            //------------------------------------------------
            // Exercise Info
            //------------------------------------------------

            VStack(alignment: .leading, spacing: 8) {

                Text(exercise.name)
                    .font(.headline)
                    .foregroundStyle(.white)

                Text(exercise.muscle)
                    .font(.subheadline)
                    .foregroundStyle(.white)

                HStack(spacing: 16) {

                    Label(
                        "\(exercise.calories) kcal",
                        systemImage: "flame.fill"
                    )
                    .foregroundStyle(.orange)

                    Label(
                        "\(exercise.duration) min",
                        systemImage: "clock.fill"
                    )
                    .foregroundStyle(.green)

                }
                .font(.caption)

            }
            .padding(.vertical, 12)
            .padding(.horizontal, 14)
            .background(
                LinearGradient(
                    colors: [
                        Color(red: 0.12, green: 0.12, blue: 0.13),
                        Color(red: 0.17, green: 0.17, blue: 0.18),
                        Color(red: 0.08, green: 0.08, blue: 0.09)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .clipShape(RoundedRectangle(cornerRadius: 16))
            
            Spacer()

            //------------------------------------------------
            // Favorite Button
            //------------------------------------------------

            Button {

                favoriteAction?()

            } label: {

                Image(systemName: exercise.isFavorite ? "heart.fill" : "heart")
                    .font(.title3)
                    .foregroundStyle(exercise.isFavorite ? .red : .gray)

            }
            .buttonStyle(.plain)

        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.white.opacity(0.08))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.white.opacity(0.08))
        )
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: .black.opacity(0.05), radius: 8)

    }

}

#Preview {

    ExerciseCard(
        exercise: WorkoutData.exercises.first!
    )

}
