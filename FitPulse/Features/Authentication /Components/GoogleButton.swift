//
//
//  GoogleButton.swift
//  FitPulse
//

import SwiftUI

struct GoogleButton: View {

    var action: () -> Void

    var body: some View {

        Button {

            action()

        } label: {

            HStack(spacing: 10) {

                Image("google")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 24, height: 24)

                Text("Continue with Google")
                    .font(.headline)
                    .foregroundStyle(.black)

            }
            .frame(maxWidth: .infinity)
            .frame(height: 55)
            .background(Color(.systemBackground))
            .overlay {

                RoundedRectangle(cornerRadius: 14)
                    .stroke(Color.gray.opacity(0.25), lineWidth: 1)

            }

        }

    }

}

#Preview {

    GoogleButton {

    }

}
