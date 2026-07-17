//
//  RootView.swift
//  FitPulse
//
//  Created by Apple Orchard on 14/07/2026.
//
//


import SwiftUI
import FirebaseAuth

struct RootView: View {

    @AppStorage("hasSeenOnboarding")
    private var hasSeenOnboarding = false

    @State private var showSplash = true
    @State private var isLoggedIn = false

    var body: some View {

        Group {

            if showSplash {

                SplashView()

            } else if !hasSeenOnboarding {

                OnboardingView()

            } else if isLoggedIn {

                MainTabView()

            } else {

                LoginView()

            }

        }
        .onAppear {

            Auth.auth().addStateDidChangeListener { _, user in

                isLoggedIn = user != nil

            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {

                withAnimation {

                    showSplash = false

                }

            }

        }

    }

}
#Preview {
    RootView()
}
//import SwiftUI
//import FirebaseAuth
//
//struct RootView: View {
//
//    @AppStorage("hasSeenOnboarding")
//    private var hasSeenOnboarding = false
//
//    @State private var showSplash = true
//
//    @State private var isLoggedIn = Auth.auth().currentUser != nil
//
//    var body: some View {
//
//        Group {
//
//            if showSplash {
//
//                SplashView()
//
//            } else if !hasSeenOnboarding {
//
//                OnboardingView()
//
//            } else if isLoggedIn {
//
//                MainTabView()
//
//            } else {
//
//                LoginView()
//
//            }
//
//        }
//        .onAppear {
//
//            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
//
//                withAnimation {
//
//                    showSplash = false
//
//                }
//
//            }
//
//        }
//        .onReceive(
//            NotificationCenter.default.publisher(
//                for: .authStateChanged
//            )
//        ) { _ in
//
//            isLoggedIn = Auth.auth().currentUser != nil
//
//        }
//
//    }
//
//}
//#Preview {
//    RootView()
//}
