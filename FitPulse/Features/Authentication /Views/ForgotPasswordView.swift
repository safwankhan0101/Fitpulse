
import SwiftUI

struct ForgotPasswordView: View {

    @Environment(\.dismiss) private var dismiss

    @StateObject private var viewModel = ForgotPasswordViewModel()

    var body: some View {

        NavigationStack {

            ScrollView(showsIndicators: false) {

                VStack(spacing: 24) {

                    // MARK: Header

                    VStack(spacing: 6) {

                        Text("Forgot Password")
                            .font(.system(size: 34, weight: .bold))

                        Text("Enter your email to receive a password reset link.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)

                    }
                    .padding(.top, 20)

                    // MARK: Illustration

                    Image(systemName: "lock.rotation")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 140, height: 140)
                        .foregroundStyle(.green)
                        .padding(.vertical, 10)

                    // MARK: Email

                    AuthTextField(
                        title: "Email",
                        placeholder: "Enter your email",
                        systemImage: "envelope",
                        text: $viewModel.email,
                        keyboardType: .emailAddress
                    )

                    // MARK: Reset Password Button

                    PrimaryButton(
                        title: "Reset Password",
                        isLoading: viewModel.isLoading
                    ) {

                        viewModel.resetPassword()

                    }

                    // MARK: Back to Login

                    Button {

                        dismiss()

                    } label: {

                        Text("Back to Login")
                            .fontWeight(.semibold)
                            .foregroundStyle(.green)

                    }
                    .padding(.top, 10)

                    Spacer(minLength: 40)

                }
                .padding(.horizontal, 24)

            }
            .scrollDismissesKeyboard(.interactively)
            .navigationBarBackButtonHidden(true)
            .toolbar(.hidden, for: .navigationBar)
            .alert(
                viewModel.isSuccess ? "Success" : "Reset Password",
                isPresented: $viewModel.showAlert
            ) {

                Button("OK") {

                    if viewModel.isSuccess {
                        dismiss()
                    }

                }

            } message: {

                Text(viewModel.message)

            }

        }

    }

}

#Preview {
    ForgotPasswordView()
}
