//
//  WorkoutNotificationManager.swift
//  FitPulse
//
//  Created by Apple Orchard on 13/07/2026.
//

//
//  WorkoutNotificationManager.swift
//  FitPulse
//

import Foundation
import UserNotifications

final class WorkoutNotificationManager {

    static let shared = WorkoutNotificationManager()

    private init() {}

    // MARK: - Ask Notification Permission

    func requestPermission() {

        UNUserNotificationCenter.current().requestAuthorization(
            options: [.alert, .sound, .badge]
        ) { granted, error in

            if granted {

                print("✅ Notification Permission Granted")

            } else {

                print("❌ Notification Permission Denied")

            }

            if let error {

                print(error.localizedDescription)

            }

        }

    }

    // MARK: - Schedule Daily Workout Reminder

    func scheduleWorkoutReminder(

        title: String,

        body: String,

        hour: Int,

        minute: Int

    ) {

        let content = UNMutableNotificationContent()

        content.title = title

        content.body = body

        content.sound = .default

        content.badge = 1

        var dateComponents = DateComponents()

        dateComponents.hour = hour

        dateComponents.minute = minute

        let trigger = UNCalendarNotificationTrigger(

            dateMatching: dateComponents,

            repeats: true

        )

        let request = UNNotificationRequest(

            identifier: "daily_workout",

            content: content,

            trigger: trigger

        )

        UNUserNotificationCenter.current().add(request) { error in

            if let error {

                print(error.localizedDescription)

            } else {

                print("✅ Workout Reminder Scheduled")

            }

        }

    }

    // MARK: - Cancel Workout Reminder

    func cancelWorkoutReminder() {

        UNUserNotificationCenter.current()
            .removePendingNotificationRequests(
                withIdentifiers: ["daily_workout"]
            )

    

    }

    // MARK: - Update Reminder

    func updateReminder(

        title: String,

        body: String,

        hour: Int,

        minute: Int

    ) {

        cancelWorkoutReminder()

        scheduleWorkoutReminder(

            title: title,

            body: body,

            hour: hour,

            minute: minute

        )

    }

}
