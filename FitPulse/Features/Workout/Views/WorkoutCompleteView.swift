

import SwiftUI

struct WorkoutCompleteView: View {

    let totalExercises: Int
    let totalCalories: Int
    let totalDuration: Int

    let onDone: () -> Void

    var body: some View {

        VStack(spacing: 32) {

            Spacer()

            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 110))
                .foregroundStyle(.green)

            Text("Workout Complete!")
                .font(.largeTitle.bold())

            VStack(spacing: 20) {

                CompleteStatCard(
                    title: "Exercises",
                    value: "\(totalExercises)"
                )

                CompleteStatCard(
                    title: "Calories Burned",
                    value: "\(totalCalories) kcal"
                )

                CompleteStatCard(
                    title: "Duration",
                    value: "\(totalDuration) min"
                )

            }

            Spacer()

            Button {

                onDone()

            } label: {

                Text("Done")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .clipShape(Capsule())

            }

        }
        .padding(24)

    }

}

#Preview {

    WorkoutCompleteView(
        totalExercises: 8,
        totalCalories: 320,
        totalDuration: 35, onDone: {}
    )

}
