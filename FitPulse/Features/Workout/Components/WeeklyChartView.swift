//
//  WeeklyChartView.swift
//  FitPulse
//


import SwiftUI

struct WeeklyChartView: View {

    private let values = [2,4,1,3,5,4,2]

    private let days = [
        "Mon",
        "Tue",
        "Wed",
        "Thu",
        "Fri",
        "Sat",
        "Sun"
    ]

    var body: some View {

        HStack(alignment: .bottom, spacing: 16) {

            ForEach(0..<7, id: \.self) { index in

                VStack {

                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.green)
                        .frame(
                            width: 28,
                            height: CGFloat(values[index]) * 25
                        )

                    Text(days[index])
                        .font(.caption)

                }

            }

        }
        .padding()
        .background(Color.gray.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 20))

    }

}

#Preview {

    WeeklyChartView()

}
