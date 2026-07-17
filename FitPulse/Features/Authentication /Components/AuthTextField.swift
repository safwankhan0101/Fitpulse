//
//  AuthTextField.swift
//  FitPulse
//
//  Created by Apple Orchard on 11/07/2026.
//
//
//  AuthTextField.swift
//  FitPulse
//

import SwiftUI

struct AuthTextField: View {

    let title: String
    let placeholder: String
    let systemImage: String

    @Binding var text: String

    var keyboardType: UIKeyboardType = .default

    var body: some View {

        VStack(alignment: .leading, spacing: 8) {

            Text(title)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            HStack(spacing: 12) {

                Image(systemName: systemImage)
                    .foregroundStyle(.gray)

                TextField(placeholder, text: $text)
                    .keyboardType(keyboardType)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()

            }
            .padding()
            .background(Color(.systemBackground))
            .overlay {

                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.gray.opacity(0.5), lineWidth: 2)

            }

        }

    }

}

#Preview {

    AuthTextField(
        title: "Email",
        placeholder: "example@gmail.com",
        systemImage: "envelope",
        text: .constant("")
    )

}
