//


import Foundation
import FirebaseFirestore

final class FirestoreService {

    static let shared = FirestoreService()

    private init() {}

    private let db = Firestore.firestore()

}

// MARK: - Save User

extension FirestoreService {

    func saveUser(_ user: UserModel) async throws {

        try db
            .collection("users")
            .document(user.id)
            .setData(from: user)

    }

}
// MARK: - Get User

extension FirestoreService {

    func getUser(userId: String) async throws -> UserModel {

        let document = try await db
            .collection("users")
            .document(userId)
            .getDocument()

        guard let user = try document.data(as: UserModel?.self) else {

            throw NSError(
                domain: "FirestoreService",
                code: -1,
                userInfo: [
                    NSLocalizedDescriptionKey: "User not found."
                ]
            )

        }

        return user

    }

}
// MARK: - Update User

extension FirestoreService {

    func updateUser(_ user: UserModel) async throws {

        try db
            .collection("users")
            .document(user.id)
            .setData(from: user, merge: true)

    }

}

// MARK: - Delete User

extension FirestoreService {

    func deleteUser(userId: String) async throws {

        try await db
            .collection("users")
            .document(userId)
            .delete()

    }

}


