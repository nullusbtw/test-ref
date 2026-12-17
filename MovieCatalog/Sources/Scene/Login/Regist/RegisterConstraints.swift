//
//  RegisterConstraints.swift
//  MovieCatalog
//
//  Created by валентин горин on 08.11.2025.
//

import UIKit
import Foundation

final class RegisterConstraints {

    static func setupConstraints(for viewController: RegisterViewController) {
        guard let view = viewController.view else { return }

        NSLayoutConstraint.activate([
            viewController.imageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            viewController.imageView.topAnchor.constraint(equalTo: view.topAnchor, constant: view.frame.height * 0.07),
            viewController.imageView.widthAnchor.constraint(equalToConstant: 150),
            viewController.imageView.heightAnchor.constraint(equalToConstant: 100),

            viewController.textRegestration.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            viewController.textRegestration.topAnchor.constraint(
                equalTo: viewController.imageView.bottomAnchor, constant: 25),
            viewController.textRegestration.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            viewController.textRegestration.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            viewController.textRegestration.heightAnchor.constraint(equalToConstant: 50),

            viewController.loginTextField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            viewController.loginTextField.topAnchor.constraint(
                equalTo: viewController.textRegestration.bottomAnchor, constant: 10),
            viewController.loginTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            viewController.loginTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            viewController.loginTextField.heightAnchor.constraint(equalToConstant: 50),

            viewController.emailTextField.topAnchor.constraint(
                equalTo: viewController.loginTextField.bottomAnchor, constant: 15),
            viewController.emailTextField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            viewController.emailTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            viewController.emailTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            viewController.emailTextField.heightAnchor.constraint(equalToConstant: 50),

            viewController.nameTextField.topAnchor.constraint(
                equalTo: viewController.emailTextField.bottomAnchor, constant: 15),
            viewController.nameTextField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            viewController.nameTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            viewController.nameTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            viewController.nameTextField.heightAnchor.constraint(equalToConstant: 50),

            viewController.passwordTextField.topAnchor.constraint(
                equalTo: viewController.nameTextField.bottomAnchor, constant: 15),
            viewController.passwordTextField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            viewController.passwordTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            viewController.passwordTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            viewController.passwordTextField.heightAnchor.constraint(equalToConstant: 50),

            viewController.repeatPasswordTextField.topAnchor.constraint(
                equalTo: viewController.passwordTextField.bottomAnchor, constant: 15),
            viewController.repeatPasswordTextField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            viewController.repeatPasswordTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            viewController.repeatPasswordTextField.trailingAnchor.constraint(
                equalTo: view.trailingAnchor, constant: -15),
            viewController.repeatPasswordTextField.heightAnchor.constraint(equalToConstant: 50),

            viewController.dateOfBirthTextField.topAnchor.constraint(
                equalTo: viewController.repeatPasswordTextField.bottomAnchor, constant: 15),
            viewController.dateOfBirthTextField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            viewController.dateOfBirthTextField.heightAnchor.constraint(equalToConstant: 50),
            viewController.dateOfBirthTextField.leadingAnchor.constraint(
                equalTo: view.leadingAnchor, constant: 15),
            viewController.dateOfBirthTextField.trailingAnchor.constraint(
                equalTo: view.trailingAnchor, constant: -15),

            viewController.calendarButton.centerYAnchor.constraint(
                equalTo: viewController.dateOfBirthTextField.centerYAnchor),
            viewController.calendarButton.trailingAnchor.constraint(
                equalTo: viewController.dateOfBirthTextField.trailingAnchor, constant: -16),
            viewController.calendarButton.widthAnchor.constraint(equalToConstant: 24),
            viewController.calendarButton.heightAnchor.constraint(equalToConstant: 24),

            viewController.genderContainer.topAnchor.constraint(
                equalTo: viewController.dateOfBirthTextField.bottomAnchor, constant: 15),
            viewController.genderContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            viewController.genderContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            viewController.genderContainer.heightAnchor.constraint(equalToConstant: 50),

            viewController.maleButton.topAnchor.constraint(equalTo: viewController.genderContainer.topAnchor),
            viewController.maleButton.leadingAnchor.constraint(equalTo: viewController.genderContainer.leadingAnchor),
            viewController.maleButton.trailingAnchor.constraint(equalTo: viewController.genderSeparator.leadingAnchor),
            viewController.maleButton.bottomAnchor.constraint(equalTo: viewController.genderContainer.bottomAnchor),

            viewController.femaleButton.topAnchor.constraint(
                equalTo: viewController.genderContainer.topAnchor),
            viewController.femaleButton.leadingAnchor.constraint(
                equalTo: viewController.genderSeparator.trailingAnchor),
            viewController.femaleButton.trailingAnchor.constraint(
                equalTo: viewController.genderContainer.trailingAnchor),
            viewController.femaleButton.bottomAnchor.constraint(
                equalTo: viewController.genderContainer.bottomAnchor),

            viewController.genderSeparator.centerXAnchor.constraint(
                equalTo: viewController.genderContainer.centerXAnchor),
            viewController.genderSeparator.topAnchor.constraint(equalTo: viewController.genderContainer.topAnchor),
            viewController.genderSeparator.bottomAnchor.constraint(
                equalTo: viewController.genderContainer.bottomAnchor),
            viewController.genderSeparator.widthAnchor.constraint(equalToConstant: 1),

            viewController.registerButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            viewController.registerButton.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -60),
            viewController.registerButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            viewController.registerButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            viewController.registerButton.heightAnchor.constraint(equalToConstant: 50),

            viewController.loginButton.topAnchor.constraint(
                equalTo: viewController.registerButton.bottomAnchor, constant: 1),
            viewController.loginButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            viewController.loginButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            viewController.loginButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            viewController.loginButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
}
