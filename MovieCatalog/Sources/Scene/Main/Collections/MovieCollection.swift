//
//  MovieCollection.swift
//  MovieCatalog
//
//  Created by валентин горин on 29.10.2025.
//

import Foundation

struct MovieCollection: Codable {
    let id: String
    var name: String
    var iconName: String
    var movieIds: [Int]
    let isDefault: Bool

    init(id: String = UUID().uuidString,
         name: String,
         iconName: String,
         movieIds: [Int] = [],
         isDefault: Bool = false) {
        self.id = id
        self.name = name
        self.iconName = iconName
        self.movieIds = movieIds
        self.isDefault = isDefault
    }
}
