//
//  ProgressChart.swift
//  FitPulse
//
//  Created by Apple Orchard on 12/07/2026.
//

//
//  ProgressChart.swift
//  FitPulse
//

import SwiftUI

struct ProgressChart: View {

    let values: [CGFloat]

    private let days = ["M", "T", "T", "W", "T", "F", "S"]

    var body: some View {

        VStack(alignment: .leading, spacing: 20) {

            Text("Progress Overview")
                .font(.headline)

            HStack(alignment: .bottom, spacing: 18) {

                ForEach(values.indices, id: \.self) { index in

                    VStack(spacing: 8) {

                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.green)
                            .frame(
                                width: 18,
                                height: values[index]
                            )

                        Text(days[index])
                            .font(.caption)
                            .foregroundStyle(.secondary)

                    }

                }

            }
            .frame(maxWidth: .infinity)

        }
        .padding()
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .shadow(
            color: .black.opacity(0.05),
            radius: 8
        )

    }

}

#Preview {

    ProgressChart(
        values: [
            32,
            58,
            28,
            42,
            36,
            72,
            90
        ]
    )

}
