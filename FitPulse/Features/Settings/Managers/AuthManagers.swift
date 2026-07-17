//
//  AuthManagers.swift
//  FitPulse
//
//  Created by Apple Orchard on 14/07/2026.
//

//
//  AuthManager.swift
//  FitPulse
//

import Foundation
import FirebaseAuth



final class AuthManager {

    static let shared = AuthManager()

    private init() {}

    func logout() throws {

        try Auth.auth().signOut()


    }

}
