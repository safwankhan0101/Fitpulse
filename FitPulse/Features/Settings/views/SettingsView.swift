

//
//  SettingsView.swift
//  FitPulse
//

import SwiftUI

struct SettingsView: View {

    @ObservedObject
    private var manager = SettingsManager.shared

    var body: some View {

        List {

            //------------------------------------------------
            // Appearance
            //------------------------------------------------

            Section("Appearance") {

                Toggle(
                    "Dark Mode",
                    isOn: $manager.darkMode
                )

            }

            //------------------------------------------------
            // Preferences
            //------------------------------------------------

            Section("Preferences") {

                Toggle(
                    "Sound Effects",
                    isOn: $manager.soundEnabled
                )

                Toggle(
                    "Metric Units",
                    isOn: $manager.metricUnits
                )

            }

            //------------------------------------------------
            // Workout Reminder
            //------------------------------------------------

            Section {

                NavigationLink {

                    WorkoutReminderView()

                } label: {

                    SettingsRow(
                        title: "Workout Reminder",
                        icon: "bell.fill"
                    )

                }

            }

            //------------------------------------------------
            // App
            //------------------------------------------------

            Section("App") {

                NavigationLink {

                    Text("Privacy Policy")

                } label: {

                    SettingsRow(
                        title: "Privacy Policy",
                        icon: "lock.shield.fill"
                    )

                }

                NavigationLink {

                    Text("About FitPulse")

                } label: {

                    SettingsRow(
                        title: "About",
                        icon: "info.circle.fill"
                    )

                }

                Button {

                    if let url = URL(
                        string: "https://apps.apple.com"
                    ) {

                        UIApplication.shared.open(url)

                    }

                } label: {

                    SettingsRow(
                        title: "Rate App",
                        icon: "star.fill"
                    )

                }

            }

        }
        .navigationTitle("Settings")

    }

}

#Preview {

    NavigationStack {

        SettingsView()

    }

}
