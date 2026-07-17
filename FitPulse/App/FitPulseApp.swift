//
//  FitPulseApp.swift
//  FitPulse
//
//  Created by Apple Orchard on 10/07/2026.
//

import SwiftUI
import Firebase

class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()

    return true
  }
}


@main
struct FitPulseApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    init() {

        WorkoutNotificationManager.shared.requestPermission()

    }

    var body: some Scene {
        WindowGroup {
            RootView()
        }
    }
}
