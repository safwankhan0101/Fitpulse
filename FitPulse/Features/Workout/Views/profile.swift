//
//  profile.swift
//  FitPulse
//
//  Created by Apple Orchard on 13/07/2026.
//

import SwiftUI

struct profile: View {
    @AppStorage("workoutReminderEnabled")
    private var isReminderEnabled = false

    @AppStorage("selectedHour")
    private var hour = 7

    @AppStorage("selectedMinute")
    private var minute = 0
    
    private var formattedTime: String {

        let formatter = DateFormatter()

        formatter.timeStyle = .short

        var components = DateComponents()

        components.hour = hour

        components.minute = minute

        let date = Calendar.current.date(from: components) ?? Date()

        return formatter.string(from: date)

    }
    var body: some View {
       
        NavigationLink {

            WorkoutReminderView()

        } label: {

            HStack {

                Image(systemName: "bell.fill")
                    .font(.title)
                    .foregroundStyle(.orange)
                    .frame(width: 50)

                VStack(alignment: .leading, spacing: 6) {

                    Text("Workout Reminder")
                        .font(.headline)

                    Text(
                        isReminderEnabled
                        ? "Every Day • \(formattedTime)"
                        : "Reminder Disabled"
                    )
                    .font(.caption)
                    .foregroundStyle(.secondary)

                }

                Spacer()

                Image(systemName: "chevron.right")
                    .foregroundStyle(.gray)

            }
            .padding()
            .background(Color.white.opacity(0.08))
            .clipShape(RoundedRectangle(cornerRadius: 20))

        }
        .buttonStyle(.plain)
    }
}

#Preview {
    profile()
}
