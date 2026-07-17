

//
//  WorkoutReminderView.swift
//  FitPulse
//

import SwiftUI

struct WorkoutReminderView: View {

    @AppStorage("workoutReminderEnabled")
    private var isReminderEnabled = false

    @AppStorage("selectedWorkout")
    private var selectedWorkout = "Beginner Full Body"

    @AppStorage("selectedRepeat")
    private var repeatOption = "Daily"

    @State private var reminderTime = Date()

    private let repeatOptions = [
        "Daily",
        "Weekdays",
        "Weekends"
    ]

    @AppStorage("selectedHour")
    private var savedHour = 7

    @AppStorage("selectedMinute")
    private var savedMinute = 0



    var body: some View {

        Form {

            //------------------------------------------------
            // Reminder
            //------------------------------------------------

            Section("Workout Reminder") {

                Toggle(
                    "Enable Reminder",
                    isOn: $isReminderEnabled
                )

            }

            //------------------------------------------------
            // Workout
            //------------------------------------------------

            Section("Workout") {

                Picker(
                    "Workout",
                    selection: $selectedWorkout
                ) {

                    ForEach(WorkoutPlanData.plans) { plan in

                        Text(plan.name)
                            .tag(plan.name)

                    }

                }

            }

            //------------------------------------------------
            // Time
            //------------------------------------------------

            Section("Reminder Time") {

                DatePicker(
                    "Time",
                    selection: $reminderTime,
                    displayedComponents: .hourAndMinute
                )

            }

            //------------------------------------------------
            // Repeat
            //------------------------------------------------

            Section("Repeat") {

                Picker(
                    "Repeat",
                    selection: $repeatOption
                ) {

                    ForEach(repeatOptions, id: \.self) {

                        Text($0)

                    }

                }

            }

            //------------------------------------------------
            // Save
            //------------------------------------------------

            Button {

                saveReminder()

            } label: {

                Text("Save Reminder")
                    .frame(maxWidth: .infinity)

            }

        }
        .onAppear {

            var components = DateComponents()

            components.hour = savedHour

            components.minute = savedMinute

            reminderTime = Calendar.current.date(from: components) ?? Date()

        }
        .navigationTitle("Workout Reminder")

    }

}

extension WorkoutReminderView {

    func saveReminder() {

        let components = Calendar.current.dateComponents(
            [.hour, .minute],
            from: reminderTime
        )

        let hour = components.hour ?? 7
        let minute = components.minute ?? 0

        // Save Settings
        savedHour = hour
        savedMinute = minute

        if isReminderEnabled {

            WorkoutNotificationManager.shared.updateReminder(

                title: "💪 Time to Workout!",

                body:
    """
    Today's workout:

    \(selectedWorkout)

    Stay consistent and reach your goals!
    """,

                hour: hour,

                minute: minute

            )

        } else {

            WorkoutNotificationManager.shared.cancelWorkoutReminder()

        }

    }

}

#Preview {

    NavigationStack {

        WorkoutReminderView()

    }

}
