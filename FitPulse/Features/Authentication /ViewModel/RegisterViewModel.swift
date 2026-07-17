//
//  RegisterViewModel.swift
//  FitPulse
//
//  Created by Apple Orchard on 11/07/2026.
//

import Foundation
import Combine 
import SwiftUI
import FirebaseAuth
import UIKit


@MainActor
final class RegisterViewModel: ObservableObject {

    // MARK: - User Input
    @Published var selectedImage: UIImage?
    @Published var fullName = ""
    @Published var email = ""
    @Published var password = ""
    @Published var confirmPassword = ""

    // MARK: - UI State

    @Published var isLoading = false
    @Published var showAlert = false
    @Published var errorMessage = ""

    // MARK: - Navigation



   

}

// MARK: - Validation

extension RegisterViewModel {

    func validate() -> Bool {

        // Full Name

        if fullName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {

            errorMessage = "Please enter your full name."
            showAlert = true
            return false

        }

        // Email

        if email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {

            errorMessage = "Please enter your email."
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

        // Password

        if password.isEmpty {

            errorMessage = "Please enter your password."
            showAlert = true
            return false

        }

        if password.count < 6 {

            errorMessage = "Password must contain at least 6 characters."
            showAlert = true
            return false

        }

        // Confirm Password

        if confirmPassword.isEmpty {

            errorMessage = "Please confirm your password."
            showAlert = true
            return false

        }

        if password != confirmPassword {

            errorMessage = "Passwords do not match."
            showAlert = true
            return false

        }

        return true

    }

}

// MARK: - Register

extension RegisterViewModel {

    func register() {

        guard validate() else { return }

        isLoading = true

        Task {

            do {

                // 1. Create Firebase User
                print("Registering email:", email)

                let firebaseUser = try await AuthService.shared.register(
                    email: email,
                    password: password
                )

                // 2. Upload Profile Image (Optional)
                var imageURL = ""

                if let image = selectedImage {

                    imageURL = try await StorageService.shared.uploadProfileImage(
                        image,
                        userId: firebaseUser.uid
                    )

                }

                // 3. Create User Model

                let user = UserModel(
                    id: firebaseUser.uid,
                    fullName: fullName,
                    email: email,
                    photoURL: imageURL,
                    age: nil,
                    height: nil,
                    weight: nil,
                    gender: nil,
                    createdAt: Date()
                )

                // 4. Save User to Firestore

                try await FirestoreService.shared.saveUser(user)
            
                
                
               // try Auth.auth().signOut()
                
               

            } catch {

                errorMessage = error.localizedDescription
                showAlert = true

            }

            isLoading = false

        }

    }

}
