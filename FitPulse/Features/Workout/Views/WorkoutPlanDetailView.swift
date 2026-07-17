//
//  WorkoutPlanDetailView.swift
//  FitPulse
//
//  Created by Apple Orchard on 13/07/2026.
//

import SwiftUI

struct WorkoutPlanDetailView: View {

    let plan: WorkoutPlan

    var body: some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 24) {

                Image(plan.image)
                    .resizable()
                    .scaledToFit()

                Text(plan.name)
                    .font(.largeTitle.bold())

                Text(plan.description)

                Label(
                    "\(plan.duration) Minutes",
                    systemImage: "clock"
                )

                Label(
                    "\(plan.difficulty.rawValue)",
                    systemImage: "bolt.fill"
                )

                Text("Exercises")
                    .font(.title2.bold())

                ForEach(plan.exercises) { exercise in

                    HStack {

                        Image(exercise.image)
                            .resizable()
                            .frame(width: 60, height: 60)

                        VStack(alignment: .leading) {

                            Text(exercise.name)

                            Text(exercise.muscle)
                                .foregroundStyle(.white)

                        }

                    }

                }

                NavigationLink {

                    WorkoutSessionView(
                        exercises: plan.exercises
                    )

                } label: {

                    Text("START PLAN")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .clipShape(Capsule())

                }

            }
            .padding()

        }

    }

}

#Preview {
    WorkoutPlanDetailView(plan: WorkoutPlan(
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
    ) )
}
