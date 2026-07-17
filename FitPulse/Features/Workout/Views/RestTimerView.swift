//
//  RestTimerView.swift
//  FitPulse
//
//  Created by Apple Orchard on 13/07/2026.
//

import SwiftUI

struct RestTimerView: View {

    let time: String
    let nextExercise: String

    let skipAction: () -> Void

    var body: some View {

        ZStack {

            Color.black
                .ignoresSafeArea()

            VStack(spacing: 35) {

                Spacer()

                Image(systemName: "figure.cooldown")
                    .font(.system(size: 70))
                    .foregroundStyle(.green)

                Text("REST")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)

                Text(time)
                    .font(.system(size: 70, weight: .bold))
                    .foregroundStyle(.green)

                VStack(spacing: 10) {

                    Text("Next Exercise")
                        .foregroundStyle(.gray)

                    Text(nextExercise)
                        .font(.title.bold())
                        .foregroundStyle(.white)

                }

                Button {

                    skipAction()

                } label: {

                    Text("SKIP REST")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .clipShape(Capsule())

                }

                Spacer()

            }
            .padding()

        }

    }

}
#Preview {

    RestTimerView(
        time: "00:30",
        nextExercise: "Push Up",
        skipAction: {

            print("Skip Rest")

        }
    )

}
