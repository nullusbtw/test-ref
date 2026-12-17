//
//  RegisterValidationService.swift
//  MovieCatalog
//
//  Created by валентин горин on 08.11.2025.
//

import Foundation

final class RegisterValidationService {

    func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }

    func validateRegistrationData(
        inputData: RegistrationInputData,
        onError: (String) -> Void
    ) -> RegistrationData? {

        guard let userName = inputData.userName?.trimmingCharacters(in: .whitespacesAndNewlines),
              !userName.isEmpty else {
            onError("Введите логин")
            return nil
        }

        guard let name = inputData.name?.trimmingCharacters(in: .whitespacesAndNewlines),
              !name.isEmpty else {
            onError("Введите имя")
            return nil
        }

        guard let email = inputData.email?.trimmingCharacters(in: .whitespacesAndNewlines),
              !email.isEmpty else {
            onError("Введите email")
            return nil
        }

        guard let password = inputData.password, !password.isEmpty,
              let repeatPassword = inputData.repeatPassword, !repeatPassword.isEmpty else {
            onError("Введите пароль")
            return nil
        }

        guard password == repeatPassword else {
            onError("Пароли не совпадают")
            return nil
        }

        guard let birthDateString = inputData.birthDateString,
              !birthDateString.isEmpty else {
            onError("Введите дату рождения")
            return nil
        }

        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd.MM.yyyy"
        guard let birthDate = dateFormatter.date(from: birthDateString) else {
            onError("Введите корректную дату рождения")
            return nil
        }

        let isoFormatter = ISO8601DateFormatter()
        isoFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        let birthDateFormatted = isoFormatter.string(from: birthDate)

        let gender: Int
        if inputData.isMaleSelected {
            gender = 0
        } else if inputData.isFemaleSelected {
            gender = 1
        } else {
            onError("Выберите пол")
            return nil
        }

        return RegistrationData(
            userName: userName,
            name: name,
            email: email,
            password: password,
            birthDate: birthDateFormatted,
            gender: gender
        )
    }
}
