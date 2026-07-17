//
//  LoginViewModel.swift
//  FitPulse
//
//  Created by Apple Orchard on 11/07/2026.
//

import Foundation
import SwiftUI
import Combine



@MainActor
final class LoginViewModel: ObservableObject {

    // MARK: - User Input

    @Published var email: String = ""
    @Published var password: String = ""

    // MARK: - UI State
   
    @Published var isLoading = false
    @Published var showAlert = false
    @Published var errorMessage = ""

    // MARK: - Navigation


}

// MARK: - Validation

extension LoginViewModel {

    /// Validate Email
    func validateEmail() -> Bool {

        if email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {

            errorMessage = "Email is required."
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

            errorMessage = "Please enter a valid email."
            showAlert = true
            return false

        }

        return true

    }

    /// Validate Password
    func validatePassword() -> Bool {

        if password.isEmpty {

            errorMessage = "Password is required."
            showAlert = true
            return false

        }

        if password.count < 6 {

            errorMessage = "Password must be at least 6 characters."
            showAlert = true
            return false

        }

        return true

    }

}

// MARK: - Authentication

extension LoginViewModel {

    func login() {

        isLoading = true

        Task {

            do {

                try await AuthService.shared.login(
                    email: email,
                    password: password
                )

                isLoading = false

               
            } catch {

                isLoading = false

                errorMessage = error.localizedDescription

                showAlert = true

            }

        }

    }
  

}
// MARK: - Google Sign In

extension LoginViewModel {

    func signInWithGoogle() {

        isLoading = true

        Task {

            do {

                _ = try await AuthService.shared.signInWithGoogle()


            } catch {

                errorMessage = error.localizedDescription
                showAlert = true

            }

            isLoading = false

        }

    }
}

