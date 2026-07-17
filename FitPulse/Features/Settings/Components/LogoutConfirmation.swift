
//  LogoutConfirmation.swift
//  FitPulse
//

import SwiftUI

struct LogoutConfirmation: View {

    let logoutAction: () -> Void

    var body: some View {

        VStack(spacing: 24) {

            Image(systemName: "rectangle.portrait.and.arrow.right")
                .font(.system(size: 60))
                .foregroundStyle(.red)

            Text("Logout?")
                .font(.title.bold())

            Text("Are you sure you want to logout?")
                .foregroundStyle(.secondary)

            HStack {

                Button("Cancel") {

                }

                Spacer()

                Button("Logout") {

                    logoutAction()

                }
                .foregroundStyle(.red)

            }

        }
        .padding()

    }

}

#Preview {
    LogoutConfirmation(logoutAction: {})
}
