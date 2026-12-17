//
//  ProfileConstraints.swift
//  MovieCatalog
//
//  Created by валентин горин on 08.11.2025.
//

import UIKit

final class ProfileConstraints {
    static func setupConstraints(for viewController: ProfileViewController) {
        guard let view = viewController.view else { return }

        NSLayoutConstraint.activate([
            viewController.avatarImageView.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor, constant: -22),
            viewController.avatarImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            viewController.avatarImageView.widthAnchor.constraint(equalToConstant: 105),
            viewController.avatarImageView.heightAnchor.constraint(equalToConstant: 105),

            viewController.nameTextProfile.leadingAnchor.constraint(
                equalTo: viewController.avatarImageView.trailingAnchor, constant: 16),
            viewController.nameTextProfile.centerYAnchor.constraint(
                equalTo: viewController.avatarImageView.centerYAnchor),
            viewController.nameTextProfile.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),

            viewController.emailTextProfile.topAnchor.constraint(
                equalTo: viewController.avatarImageView.bottomAnchor, constant: 32),
            viewController.emailTextProfile.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            viewController.emailTextProfile.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),

            viewController.emailTextField.topAnchor.constraint(
                equalTo: viewController.emailTextProfile.bottomAnchor, constant: 8),
            viewController.emailTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            viewController.emailTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            viewController.emailTextField.heightAnchor.constraint(equalToConstant: 50),

            viewController.linkAvatarTextProfile.topAnchor.constraint(
                equalTo: viewController.emailTextField.bottomAnchor, constant: 16),
            viewController.linkAvatarTextProfile.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            viewController.linkAvatarTextProfile.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),

            viewController.linkAvatarProfile.topAnchor.constraint(
                equalTo: viewController.linkAvatarTextProfile.bottomAnchor, constant: 8),
            viewController.linkAvatarProfile.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            viewController.linkAvatarProfile.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            viewController.linkAvatarProfile.heightAnchor.constraint(equalToConstant: 50),

            viewController.nameFullTextProfile.topAnchor.constraint(
                equalTo: viewController.linkAvatarProfile.bottomAnchor, constant: 16),
            viewController.nameFullTextProfile.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            viewController.nameFullTextProfile.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),

            viewController.nameTextField.topAnchor.constraint(
                equalTo: viewController.nameFullTextProfile.bottomAnchor, constant: 8),
            viewController.nameTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            viewController.nameTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            viewController.nameTextField.heightAnchor.constraint(equalToConstant: 50),

            viewController.dateOfBirthdayTextProfile.topAnchor.constraint(
                equalTo: viewController.nameTextField.bottomAnchor, constant: 16),
            viewController.dateOfBirthdayTextProfile.leadingAnchor.constraint(
                equalTo: view.leadingAnchor, constant: 16),
            viewController.dateOfBirthdayTextProfile.trailingAnchor.constraint(
                equalTo: view.trailingAnchor, constant: -16),

            viewController.dateOfBirthdayTextField.topAnchor.constraint(
                equalTo: viewController.dateOfBirthdayTextProfile.bottomAnchor, constant: 8),
            viewController.dateOfBirthdayTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            viewController.dateOfBirthdayTextField.trailingAnchor.constraint(
                equalTo: view.trailingAnchor, constant: -16),
            viewController.dateOfBirthdayTextField.heightAnchor.constraint(equalToConstant: 50),

            viewController.genderTextProfile.topAnchor.constraint(
                equalTo: viewController.dateOfBirthdayTextField.bottomAnchor, constant: 16),
            viewController.genderTextProfile.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            viewController.genderTextProfile.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),

            viewController.genderContainer.topAnchor.constraint(
                equalTo: viewController.genderTextProfile.bottomAnchor, constant: 8),
            viewController.genderContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            viewController.genderContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            viewController.genderContainer.heightAnchor.constraint(equalToConstant: 50),

            viewController.maleButton.leadingAnchor.constraint(equalTo: viewController.genderContainer.leadingAnchor),
            viewController.maleButton.topAnchor.constraint(equalTo: viewController.genderContainer.topAnchor),
            viewController.maleButton.bottomAnchor.constraint(equalTo: viewController.genderContainer.bottomAnchor),
            viewController.maleButton.widthAnchor.constraint(
                equalTo: viewController.genderContainer.widthAnchor, multiplier: 0.5),

            viewController.femaleButton.trailingAnchor.constraint(
                equalTo: viewController.genderContainer.trailingAnchor),
            viewController.femaleButton.topAnchor.constraint(equalTo: viewController.genderContainer.topAnchor),
            viewController.femaleButton.bottomAnchor.constraint(equalTo: viewController.genderContainer.bottomAnchor),
            viewController.femaleButton.widthAnchor.constraint(
                equalTo: viewController.genderContainer.widthAnchor, multiplier: 0.5),

            viewController.genderSeparator.centerXAnchor.constraint(
                equalTo: viewController.genderContainer.centerXAnchor),
            viewController.genderSeparator.topAnchor.constraint(equalTo: viewController.genderContainer.topAnchor),
            viewController.genderSeparator.bottomAnchor.constraint(
                equalTo: viewController.genderContainer.bottomAnchor),
            viewController.genderSeparator.widthAnchor.constraint(equalToConstant: 1),

            viewController.logoutButton.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -55),
            viewController.logoutButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }
}
