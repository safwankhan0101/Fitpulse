
//  WorkoutCard.swift
//  FitPulse
//

import SwiftUI

struct WorkoutCard: View {

    let title: String
    let level: String
    let duration: String
    let imageName: String

    var startAction: (() -> Void)? = nil

    var body: some View {

        ZStack {

            RoundedRectangle(cornerRadius: 28)
                .fill(
                    LinearGradient(
                        colors: [
                            Color.green,
                            Color.green.opacity(0.75)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            HStack {

                VStack(alignment: .leading, spacing: 12) {

                    Text(title)
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(.white)

                    HStack(spacing: 10) {

                        Label(level,
                              systemImage: "bolt.fill")

                        Label(duration,
                              systemImage: "clock.fill")

                    }
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.9))

                }

                Spacer()

                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 150)

            }
            .padding()

        }
        .frame(height: 140)

    }

}

#Preview {

    WorkoutCard(
        title: "Chest & Triceps",
        level: "Intermediate",
        duration: "45 min",
        imageName: "workout_banner"
    )

}
