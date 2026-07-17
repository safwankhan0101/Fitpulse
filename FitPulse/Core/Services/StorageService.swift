



import Foundation
import UIKit
import FirebaseStorage

final class StorageService {

    static let shared = StorageService()

    private init() { }

    private let storage = Storage.storage().reference()

}

// MARK: - Upload Profile Image

extension StorageService {

    func uploadProfileImage(
        _ image: UIImage,
        userId: String
    ) async throws -> String {

        guard let imageData = image.jpegData(compressionQuality: 0.7) else {

            throw NSError(
                domain: "StorageService",
                code: -1,
                userInfo: [
                    NSLocalizedDescriptionKey: "Failed to convert image."
                ]
            )

        }

        let imageRef = storage
            .child("profile_images")
            .child("\(userId).jpg")

        let metadata = StorageMetadata()
        metadata.contentType = "image/jpeg"

        _ = try await imageRef.putDataAsync(
            imageData,
            metadata: metadata
        )

        let downloadURL = try await imageRef.downloadURL()

        return downloadURL.absoluteString

    }

}
// MARK: - Delete Profile Image

extension StorageService {

    func deleteProfileImage(
        userId: String
    ) async throws {

        let imageRef = storage
            .child("profile_images")
            .child("\(userId).jpg")

        try await imageRef.delete()

    }

}
// MARK: - Update Profile Image

extension StorageService {

    func updateProfileImage(
        _ image: UIImage,
        userId: String
    ) async throws -> String {

        try await deleteProfileImage(userId: userId)

        return try await uploadProfileImage(
            image,
            userId: userId
        )

    }

}
