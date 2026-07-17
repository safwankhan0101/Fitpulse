


import Foundation
import FirebaseFirestore

struct UserModel: Codable, Identifiable {

    var id: String
    var fullName: String
    var email: String
    var photoURL: String

    var age: Int?
    var height: Double?
    var weight: Double?
    var gender: String?

    var createdAt: Date

}
