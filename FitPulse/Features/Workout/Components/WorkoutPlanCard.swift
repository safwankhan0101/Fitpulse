//
//  WorkoutPlanCard.swift
//  FitPulse
//
//  Created by Apple Orchard on 13/07/2026.
//

import SwiftUI

struct WorkoutPlanCard: View {

    let plan: WorkoutPlan

    var body: some View {

        HStack(spacing: 18) {

            Image(plan.image)
                .resizable()
                .scaledToFill()
                .frame(width: 90, height: 90)
                .clipShape(RoundedRectangle(cornerRadius: 18))

            VStack(alignment: .leading, spacing: 8) {

                Text(plan.name)
                    .font(.headline)

                Text(plan.description)
                    .foregroundStyle(.secondary)

                HStack {

                    Label(
                        "\(plan.duration) min",
                        systemImage: "clock"
                    )

                    Label(
                        "\(plan.exercises.count)",
                        systemImage: "figure.strengthtraining.traditional"
                    )

                }
                .font(.caption)
                .foregroundStyle(.green)

            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundStyle(.gray)

        }
        .padding()
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: .black.opacity(0.05), radius: 8)

    }

}

#Preview {

    WorkoutPlanCard(
        plan: WorkoutPlan(
            name: "Beginner Full Body",
            description: "Perfect for beginners",
            image: "fullBody_Workout", // Replace with one of your asset images
            duration: 20,
            difficulty: .beginner,
            exercises: [
                WorkoutExercise(
                    name: "Push Up",
                    image: "chest1",
                    bodyPart: "Upper Body",
                    muscle: "Chest",
                    equipment: "Body Weight",
                    difficulty: .beginner,
                    calories: 120,
                    duration: 15,
                    instructions: [
                        "Keep your body straight.",
                        "Lower yourself slowly.",
                        "Push back up."
                    ],
                    category: .chest,
                    sets: 3,
                    timerPerSet: 30
                ),
                WorkoutExercise(
                    name: "Squat",
                    image: "squat1",
                    bodyPart: "Lower Body",
                    muscle: "Legs",
                    equipment: "Body Weight",
                    difficulty: .beginner,
                    calories: 100,
                    duration: 15,
                    instructions: [
                        "Stand with feet shoulder-width apart.",
                        "Lower into a squat.",
                        "Return to standing."
                    ],
                    category: .legs,
                    sets: 3,
                    timerPerSet: 30
                )
            ]
        )
    )

}
