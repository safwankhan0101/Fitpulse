//
//  OnboardingCard.swift
//  FitPulse
//

import SwiftUI

struct OnboardingCard: View {

    let page: OnboardingPage
    @Binding var currentPage: Int
    var onSkip: () -> Void
    var onFinish: () -> Void
    @State private var goToLogin = false
    var body: some View {

        VStack {

            // MARK: - Skip Button

            Button {

                onSkip()

            } label: {
                Text("Skip")
                .font(.system(size: 17, weight: .semibold))
                      .foregroundStyle(.white)
                      .padding(.horizontal, 18)
                      .padding(.vertical, 10)
                      .background(
                          Capsule()
                              .fill(Color.green)
                      )

            }
            .padding(.horizontal, 24)
            .padding(.top, 8)

            Spacer()

            // MARK: - Image

            Image(page.image)
                .resizable()
                .scaledToFit()
                .frame(height: 250)

            Spacer()

            // MARK: - Title

            HStack(spacing: 0) {

                Text(page.title + " ")
                    .foregroundStyle(.black)

                Text(page.highlightedWord)
                    .foregroundStyle(.green)

            }
            .font(.system(size: 36, weight: .bold))

            // MARK: - Description

            Text(page.description)
                .font(.title3)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 30)
                .padding(.top, 10)

            Spacer()

            // MARK: - Bottom Controls

            ZStack {
                
                HStack {

                    Spacer()

                    HStack(spacing: 8) {

                        ForEach(0..<onboardingPages.count, id: \.self) { index in

                            Circle()
                                .fill(index == currentPage ? .green : .gray.opacity(0.3))
                                .frame(width: 10, height: 10)

                        }

                    }

                    Spacer()

                }

                HStack {

                    Spacer()

                    Button {

                        if currentPage == onboardingPages.count - 1 {

                            onFinish()

                        } else {

                            withAnimation(.easeInOut(duration: 0.35)) {
                                currentPage += 1
                            }

                        }

                    } label: {

                        Circle()
                            .fill(Color.green)
                            .frame(width: 64, height: 64)
                            .overlay {

                                Image(systemName: "arrow.right")
                                    .font(.title2.bold())
                                    .foregroundStyle(.white)

                            }

                    }

                }

            }
            .padding(.horizontal, 30)
            .padding(.bottom, 40)
            .padding(.horizontal, 30)
            .padding(.bottom, 40)

        }
        .background(Color.white)
        .ignoresSafeArea()

    }

}

#Preview {

    OnboardingCard(
        page: onboardingPages[0],
        currentPage: .constant(0),
        onSkip: {
            print("Skip")
        }, onFinish: {
            print("Finish")
        }
    )

}
