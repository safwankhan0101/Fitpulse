

//  UserProfile.swift
//  FitPulse
//

import Foundation

struct UserProfile: Codable {

    var name: String
    var email: String
    var age: Int
    var gender: String
    var height: Double
    var weight: Double

    var profileImage: Data?

    static let empty = UserProfile(

        name: "your name",
        email: "enter you email got edit profile",
        age: 22,
        gender: "Male",
        height: 175,
        weight: 70,
        profileImage: nil

    )

}
