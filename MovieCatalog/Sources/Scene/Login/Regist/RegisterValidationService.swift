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
        guard let userName = requiredTrimmed(inputData.userName, error: "Введите логин", onError: onError),
              let name = requiredTrimmed(inputData.name, error: "Введите имя", onError: onError),
              let email = requiredTrimmed(inputData.email, error: "Введите email", onError: onError),
              let password = validatedPassword(inputData, onError: onError),
              let birthDate = validatedBirthDate(inputData.birthDateString, onError: onError),
              let gender = selectedGender(inputData, onError: onError) else {
            return nil
        }

        return RegistrationData(
            userName: userName,
            name: name,
            email: email,
            password: password,
            birthDate: birthDate,
            gender: gender
        )
    }

    private func requiredTrimmed(_ value: String?, error: String, onError: (String) -> Void) -> String? {
        guard let trimmed = value?.trimmingCharacters(in: .whitespacesAndNewlines), !trimmed.isEmpty else {
            onError(error)
            return nil
        }
        return trimmed
    }

    private func validatedPassword(_ inputData: RegistrationInputData, onError: (String) -> Void) -> String? {
        guard let password = inputData.password, !password.isEmpty,
              let repeatPassword = inputData.repeatPassword, !repeatPassword.isEmpty else {
            onError("Введите пароль")
            return nil
        }

        guard password == repeatPassword else {
            onError("Пароли не совпадают")
            return nil
        }

        return password
    }

    private func validatedBirthDate(_ birthDateString: String?, onError: (String) -> Void) -> String? {
        guard let birthDateString = birthDateString, !birthDateString.isEmpty else {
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
        return isoFormatter.string(from: birthDate)
    }

    private func selectedGender(_ inputData: RegistrationInputData, onError: (String) -> Void) -> Int? {
        if inputData.isMaleSelected {
            return 0
        }
        if inputData.isFemaleSelected {
            return 1
        }
        onError("Выберите пол")
        return nil
    }
}
