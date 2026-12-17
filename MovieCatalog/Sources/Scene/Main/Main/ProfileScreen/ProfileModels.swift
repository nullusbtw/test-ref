//
//  ProfileModels.swift
//  MovieCatalog
//
//  Created by валентин горин on 08.11.2025.
//

import Foundation

struct UserProfile: Codable {
    let id: String
    let email: String
    let nickName: String?
    let avatarLink: String?
    let name: String?
    let birthDate: String?
    let gender: Int?
}
