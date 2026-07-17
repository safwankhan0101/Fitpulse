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

    @Published var email = ""
    @Published var password = ""

    @Published var isLoading = false
    @Published var errorMessage = ""

    func login() {

        print("Login tapped")

    }

    func signInWithGoogle() {

        print("Google Sign In tapped")

    }

}
