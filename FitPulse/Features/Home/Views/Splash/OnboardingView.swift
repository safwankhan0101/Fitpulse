//
//  OnboardingView.swift
//  FitPulse
//

import SwiftUI

struct OnboardingView: View {

    @State private var currentPage = 0
    @State private var goToLogin = false

    var body: some View {

        TabView(selection: $currentPage) {

            ForEach(Array(onboardingPages.enumerated()), id: \.offset) { index, page in

                OnboardingCard(
                    page: page,
                    currentPage: $currentPage,
                    onSkip: {

                        goToLogin = true

                    },
                    onFinish: {

                        goToLogin = true

                    }
                )
                .tag(index)

            }

        }
        .tabViewStyle(.page(indexDisplayMode: .never))
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
        .background(Color.white)
        .navigationDestination(isPresented: $goToLogin) {

            LoginView()

        }

    }

}

#Preview {

    NavigationStack {

        OnboardingView()

    }

}
