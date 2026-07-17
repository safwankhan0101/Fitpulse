//  PasswordTextField.swift
//  FitPulse
//

import SwiftUI

struct PasswordTextField: View {

    let title: String

    @Binding var password: String

    @State private var isSecure = true

    var body: some View {

        VStack(alignment: .leading, spacing: 8) {

            Text(title)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            HStack {

                Image(systemName: "lock")
                    .foregroundStyle(.gray)

                if isSecure {

                    SecureField("Password", text: $password)

                } else {

                    TextField("Password", text: $password)

                }

                Button {

                    isSecure.toggle()

                } label: {

                    Image(systemName: isSecure ? "eye.slash" : "eye")
                        .foregroundStyle(.gray)

                }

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

    PasswordTextField(
        title: "Password",
        password: .constant("")
    )

}
