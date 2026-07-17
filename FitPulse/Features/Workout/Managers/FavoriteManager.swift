//
//  FavoriteManager.swift
//  FitPulse
//


import Foundation

final class FavoriteManager {

    static let shared = FavoriteManager()

    private let key = "favorite_exercises"

    private init() {}

    func loadFavorites() -> Set<UUID> {

        guard
            let data = UserDefaults.standard.data(forKey: key),
            let ids = try? JSONDecoder().decode([UUID].self, from: data)
        else {
            return []
        }

        return Set(ids)
    }

    func saveFavorites(_ favorites: Set<UUID>) {

        guard let data = try? JSONEncoder().encode(Array(favorites)) else {
            return
        }

        UserDefaults.standard.set(data, forKey: key)
    }
}
