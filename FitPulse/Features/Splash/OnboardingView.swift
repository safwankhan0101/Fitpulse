//
//  OnboardingView.swift
//  FitPulse
//

import SwiftUI

import SwiftUI

struct OnboardingView: View {

    @AppStorage("hasSeenOnboarding")
    private var hasSeenOnboarding = false

    @State private var currentPage = 0

    var body: some View {

        TabView(selection: $currentPage) {

            ForEach(Array(onboardingPages.enumerated()), id: \.offset) { index, page in

                OnboardingCard(
                    page: page,
                    currentPage: $currentPage,
                    onSkip: {

                        hasSeenOnboarding = true

                    },
                    onFinish: {

                        hasSeenOnboarding = true

                    }
                )
                .tag(index)

            }

        }
        .tabViewStyle(.page(indexDisplayMode: .never))
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
        .background(Color.white)

    }

}

#Preview {

    NavigationStack {

        OnboardingView()

    }

}
