//
//  SplashView.swift
//  FitPulse
//

import SwiftUI

struct SplashView: View {

    @State private var progress: CGFloat = 0
   

    var body: some View {

        NavigationStack {

            ZStack {

                Color.black
                    .ignoresSafeArea()

                VStack {

                    Spacer()

                    // Logo
                    Image("fitpulse_logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200, height: 200)
                    
                    // App Name
                    HStack(spacing: 0) {

                                Text("FitP")
                                    .foregroundStyle(Color.green)

                                Text("ulse")
                                    .foregroundStyle(.white)

                            }
                            .font(.system(size: 52,
                                          weight: .bold,
                                          design: .rounded))
                       
                    Text("Stronger Every Day")
                        .foregroundStyle(.white)

                    Spacer()

                    // MARK: - Loading Bar

                    ZStack(alignment: .leading) {

                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.gray.opacity(0.3))
                            .frame(width: 300, height: 6)

                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.green)
                            .frame(width: progress * 300, height: 6)

                    }
                    .padding(.bottom, 50)


                }

            }
            .navigationBarHidden(true)
            .onAppear {

                // Animate loading bar
                withAnimation(.linear(duration: 2)) {
                    progress = 1
                }
            }

        }

    }

}

#Preview {
    SplashView()
}
