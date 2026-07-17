//
///
//  AuthService.swift
//  FitPulse
//

import Foundation
import FirebaseAuth
import Firebase
import GoogleSignIn


final class AuthService {

    static let shared = AuthService()

    private init() {}

    // MARK: Current User

    var currentUser: User? {
        Auth.auth().currentUser
    }

    // MARK: Login

    func login(
        email: String,
        password: String
    ) async throws {

        try await Auth.auth().signIn(
            withEmail: email,
            password: password
        )

    }

    // MARK: - Register

    func register(
        email: String,
        password: String
    ) async throws -> User {

        let result = try await Auth.auth().createUser(
            withEmail: email,
            password: password
        )

        return result.user

    }

    // MARK: Forgot Password

    func resetPassword(email: String) async throws {

        try await Auth.auth().sendPasswordReset(
            withEmail: email
        )

    }

    // MARK: Logout

    func signOut() throws {

        try Auth.auth().signOut()

    }
    
    // MARK: - Google Sign In

    func signInWithGoogle() async throws -> User {

        guard let clientID = FirebaseApp.app()?.options.clientID else {
            throw NSError(
                domain: "Google Sign In",
                code: -1,
                userInfo: [NSLocalizedDescriptionKey: "Missing Client ID"]
            )
        }

        let config = GIDConfiguration(clientID: clientID)

        guard let windowScene = await UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let rootViewController = await windowScene.windows.first?.rootViewController else {

            throw NSError(
                domain: "Google Sign In",
                code: -1,
                userInfo: [NSLocalizedDescriptionKey: "Root ViewController not found"]
            )
        }

        GIDSignIn.sharedInstance.configuration = config

        let result = try await GIDSignIn.sharedInstance.signIn(
            withPresenting: rootViewController
        )

        guard let idToken = result.user.idToken?.tokenString else {

            throw NSError(
                domain: "Google Sign In",
                code: -1,
                userInfo: [NSLocalizedDescriptionKey: "Unable to get ID Token"]
            )
        }

        let accessToken = result.user.accessToken.tokenString

        let credential = GoogleAuthProvider.credential(
            withIDToken: idToken,
            accessToken: accessToken
        )

        let authResult = try await Auth.auth().signIn(
            with: credential
        )

        return authResult.user
    }
  

}
