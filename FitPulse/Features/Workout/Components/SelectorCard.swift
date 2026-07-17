
//  SelectorCard.swift
//  FitPulse
//

import SwiftUI

struct SelectorCard: View {

    let title: String
    let value: String

    let minusAction: () -> Void
    let plusAction: () -> Void

    var body: some View {

        VStack(spacing: 12) {

            Text(title)
                .font(.caption)
                .foregroundStyle(.gray)

            HStack {

                Button {

                    minusAction()

                } label: {

                    Image(systemName: "minus")
                        .font(.title2.bold())
                        .foregroundStyle(.white)
                        .frame(width: 44, height: 44)

                }

                Spacer()

                Text(value)
                    .font(.title.bold())
                    .foregroundStyle(.white)

                Spacer()

                Button {

                    plusAction()

                } label: {

                    Image(systemName: "plus")
                        .font(.title2.bold())
                        .foregroundStyle(.green)
                        .frame(width: 44, height: 44)

                }

            }
            .padding(.horizontal)

            .frame(height: 72)

            .background(

                RoundedRectangle(cornerRadius: 18)
                    .fill(Color.white.opacity(0.08))

            )

        }

    }

}

#Preview {

    ZStack {

        Color.black
            .ignoresSafeArea()

        SelectorCard(
            title: "SETS",
            value: "3",
            minusAction: {},
            plusAction: {}
        )

    }

}
