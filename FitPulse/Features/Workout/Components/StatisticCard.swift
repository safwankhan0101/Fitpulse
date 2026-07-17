//
//  StatisticCard.swift
//  FitPulse
//
//  Created by Apple Orchard on 13/07/2026.
//
import SwiftUI

struct StatisticCard: View {

    let title: String
    let value: String
    let color: Color
    let icon: String

    var body: some View {

        VStack(spacing: 14) {

            Image(systemName: icon)
                .font(.system(size: 30))
                .foregroundStyle(color)

            Text(value)
                .font(.title.bold())

            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)

        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.gray.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 20))

    }

}

#Preview {

    StatisticCard(
        title: "Calories",
        value: "3200",
        color: .orange,
        icon: "flame.fill"
    )

}
