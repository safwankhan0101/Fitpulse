////
//  OverviewCard.swift
//  FitPulse
//

import SwiftUI

struct OverviewCard: View {

    let title: String
    let value: String
    let subtitle: String
    let color: Color
    let icon: String

    var body: some View {

        HStack(alignment: .top,spacing: 12) {

            ZStack {

                RoundedRectangle(cornerRadius: 8)
                    .fill(color.opacity(0.12))
                    .frame(width: 34, height: 34)
                Image(systemName: icon)
                    .foregroundStyle(color)
                    .font(.system(size: 15, weight: .semibold))

            }

            VStack(alignment: .leading, spacing: 4) {

                Text(title)
                    .font(.subheadline.bold())

                HStack(spacing: 2) {

                    Text(value)
                        .font(.title3.bold())
                        .foregroundStyle(color)

                    Text(subtitle)
                        .font(.caption2)
                        .foregroundStyle(.secondary)

                }

            }

            Spacer()

        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .shadow(color: .black.opacity(0.05), radius: 8)

    }

}

#Preview {

    OverviewCard(
        title: "Calories",
        value: "450",
        subtitle: "/2000 kcal",
        color: .orange,
        icon: "flame.fill"
    )

}
