//
//
//  WorkoutCategoryCard.swift
//  FitPulse
//

import SwiftUI



struct WorkoutCategoryCard: View {

    let title: String
    let isSelected: Bool
    var action: (() -> Void)? = nil

    var body: some View {

        Button {

            action?()

        } label: {

            Text(title)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(
                    isSelected ? .white : .primary
                )
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
                .background(
                    isSelected ?
                    Color.green :
                    Color.gray.opacity(0.12)
                )
                .clipShape(Capsule())

        }

    }

}

#Preview {

    HStack {

        WorkoutCategoryCard(
            title: "Chest",
            isSelected: true
        )

        WorkoutCategoryCard(
            title: "Back",
            isSelected: false
        )

    }

}
