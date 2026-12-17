//
//  CollectionsManager.swift
//  MovieCatalog
//
//  Created by валентин горин on 29.10.2025.
//

import Foundation

final class CollectionsManager {
    static let shared = CollectionsManager()
    private let userDefaults = UserDefaults.standard
    private let collectionsKey = "movie_collections"

    private init() {
        createDefaultCollectionsIfNeeded()
    }

    private func createDefaultCollectionsIfNeeded() {
        if getCollections().isEmpty {
            let favoriteCollection = MovieCollection(
                name: "Избранное",
                iconName: "heart",
                movieIds: [],
                isDefault: true
            )
            saveCollection(favoriteCollection)
        }
    }

    func getCollections() -> [MovieCollection] {
        guard let data = userDefaults.data(forKey: collectionsKey) else { return [] }
        do {
            return try JSONDecoder().decode([MovieCollection].self, from: data)
        } catch {
            print("Error: \(error)")
            return []
        }
    }

    func saveCollection(_ collection: MovieCollection) {
        var collections = getCollections()
        if let index = collections.firstIndex(where: { $0.id == collection.id }) {
            collections[index] = collection
        } else {
            collections.append(collection)
        }
        saveCollections(collections)
    }

    func deleteCollection(_ collectionId: String) {
        var collections = getCollections()
        collections.removeAll { $0.id == collectionId && !$0.isDefault }
        saveCollections(collections)
    }

    private func saveCollections(_ collections: [MovieCollection]) {
        do {
            let data = try JSONEncoder().encode(collections)
            userDefaults.set(data, forKey: collectionsKey)
        } catch {
            print("Error: \(error)")
        }
    }
}
