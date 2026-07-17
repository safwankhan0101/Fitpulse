//
//  CircularTimer.swift
//  FitPulse
//

import SwiftUI

struct CircularTimer: View {

    let progress: Double
    let time: String

    var body: some View {

        ZStack {

            Circle()
                .stroke(Color.white.opacity(0.12), lineWidth: 18)

            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    Color.green,
                    style: StrokeStyle(
                        lineWidth: 18,
                        lineCap: .round
                    )
                )
                .rotationEffect(.degrees(-90))
                .animation(.linear(duration: 1), value: progress)

            Text(time)
                .font(.system(size: 54, weight: .bold))
                .foregroundStyle(.white)

        }
        .frame(width: 260, height: 260)

    }

}

#Preview {

    CircularTimer(
        progress: 0.65,
        time: "00:28"
    )
    .padding()
    .background(.black)

}
