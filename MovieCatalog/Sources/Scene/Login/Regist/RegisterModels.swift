//
//  RegisterModels.swift
//  MovieCatalog
//
//  Created by валентин горин on 08.11.2025.
//

import Foundation

struct TokenModel: Codable {
    let token: String
}

struct RegistrationData {
    let userName: String
    let name: String
    let email: String
    let password: String
    let birthDate: String
    let gender: Int
}

struct RegistrationInputData {
    let userName: String?
    let name: String?
    let email: String?
    let password: String?
    let repeatPassword: String?
    let birthDateString: String?
    let isMaleSelected: Bool
    let isFemaleSelected: Bool
}

enum RegistrationError: Error, LocalizedError {
    case networkError(String)
    case serverError(Int)
    case validationError(String)

    var errorDescription: String? {
        switch self {
        case .networkError(let message):
            return "Ошибка сети: \(message)"
        case .serverError(let code):
            switch code {
            case 400:
                return "Неверные данные запроса или пользователь с таким email уже существует"
            default:
                return "Неизвестная ошибка сервера: \(code)"
            }
        case .validationError(let message):
            return message
        }
    }
}
