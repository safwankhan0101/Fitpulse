
import Foundation
import SwiftUI
import Combine
@MainActor
final class ForgotPasswordViewModel: ObservableObject {

    // MARK: Input

    @Published var email = ""

    // MARK: UI State

    @Published var isLoading = false
    @Published var showAlert = false
    @Published var isSuccess = false
    @Published var message = ""

}

// MARK: - Validation

extension ForgotPasswordViewModel {

    func validate() -> Bool {

        if email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {

            message = "Please enter your email."
            showAlert = true
            return false

        }

        let emailRegex =
        "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"

        let predicate = NSPredicate(
            format: "SELF MATCHES %@",
            emailRegex
        )

        if !predicate.evaluate(with: email) {

            message = "Please enter a valid email."
            showAlert = true
            return false

        }

        return true

    }

}

// MARK: - Reset Password

extension ForgotPasswordViewModel {

    func resetPassword() {

        guard validate() else { return }

        isLoading = true

        Task {

            do {

                try await AuthService.shared.resetPassword(
                    email: email
                )

                isSuccess = true
                message = """
                Password reset email sent successfully.

                Please check your inbox and spam folder.
                """

            } catch {

                isSuccess = false
                message = error.localizedDescription

            }

            showAlert = true
            isLoading = false

        }

    }

}
