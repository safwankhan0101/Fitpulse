
//  AchievementCard.swift
//  FitPulse
//

import SwiftUI

struct AchievementCard: View {

    let achievement: Achievement

    var body: some View {

        HStack(spacing: 18) {

            Image(systemName: achievement.icon)

                .font(.system(size: 30))

                .foregroundStyle(

                    achievement.isUnlocked ?

                    Color(

                        achievement.color

                    ) : .gray

                )

                .frame(width: 60)

            VStack(alignment: .leading, spacing: 6) {

                Text(achievement.title)

                    .font(.headline)

                Text(achievement.description)

                    .font(.caption)

                    .foregroundStyle(.secondary)

            }

            Spacer()

            Image(systemName:

                    achievement.isUnlocked ?

                  "checkmark.circle.fill"

                  :

                  "lock.fill"

            )

            .foregroundStyle(

                achievement.isUnlocked ?

                .green

                :

                .gray

            )

        }
        .padding()

        .background(Color.white)

        .clipShape(

            RoundedRectangle(

                cornerRadius: 20

            )

        )

        .shadow(

            color: .black.opacity(0.05),

            radius: 5

        )

    }

}

#Preview {

    AchievementCard(

        achievement: Achievement(

            title: "First Workout",

            description: "Complete your first workout",

            icon: "figure.run",

            color: "green",

            isUnlocked: true

        )

    )

}
