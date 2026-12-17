//
//  Models.swift
//  MovieCatalog
//
//  Created by валентин горин on 07.11.2025.
//

import Foundation

struct MovieResponse: Codable {
    let movies: [Movie]
    let pageInfo: PageInfo
}

struct FavoriteMoviesResponse: Codable {
    let movies: [Movie]
}

struct Movie: Codable {
    let id: String
    let name: String
    let poster: String?
    let year: Int?
    let country: String?
    let genres: [Genre]?
    let reviews: [Review]?
    let time: Int?
    let tagline: String?
    let description: String?
    let director: String?
    let budget: Int?
    let fees: Int?
    let ageLimit: Int?
}

struct Genre: Codable {
    let id: String
    let name: String
}

struct Review: Codable {
    let id: String
    let rating: Int
    let reviewText: String?
    let isAnonymous: Bool?
    let createDateTime: String?
    let author: Author?
}

struct Author: Codable {
    let userId: String
    let nickName: String
    let avatar: String?
}

struct PageInfo: Codable {
    let pageSize: Int
    let pageCount: Int
    let currentPage: Int
}

struct ReviewRequest: Codable {
    let reviewText: String
    let rating: Int
    let isAnonymous: Bool
}
