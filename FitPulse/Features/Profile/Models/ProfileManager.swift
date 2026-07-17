//
//  ProfileManager.swift
//  FitPulse
//

import Foundation
import SwiftUI
import Combine


final class ProfileManager: ObservableObject {

    static let shared = ProfileManager()

    @Published var profile: UserProfile = .empty

    private let key = "user_profile"

    private init() {

        loadProfile()

    }

    // MARK: Save

    func saveProfile(_ profile: UserProfile) {

        self.profile = profile

        guard let data = try? JSONEncoder().encode(profile) else {

            return

        }

        UserDefaults.standard.set(data, forKey: key)

    }

    // MARK: Load

    func loadProfile() {

        guard

            let data = UserDefaults.standard.data(forKey: key),

            let profile = try? JSONDecoder().decode(

                UserProfile.self,

                from: data

            )

        else {

            self.profile = .empty

            return

        }

        self.profile = profile

    }

}
