//
//  ProfileStatCard.swift
//  FitPulse
//
//  Created by Apple Orchard on 14/07/2026.
//
//
//  ProfileStatCard.swift
//  FitPulse
//

import SwiftUI

struct ProfileStatCard: View {

    let title: String
    let value: String

    var body: some View {

        VStack(spacing: 6) {

            Text(value)
                .font(.title3.bold())
                .foregroundStyle(.black)

            Text(title)
                .font(.caption)
                .foregroundStyle(.gray)

        }
        .frame(maxWidth: .infinity)

    }

}

#Preview {

    HStack {

        ProfileStatCard(
            title: "Workouts",
            value: "120"
        )

        ProfileStatCard(
            title: "Calories",
            value: "12,450"
        )

        ProfileStatCard(
            title: "Streak",
            value: "15 Days"
        )

    }
    .padding()

}
