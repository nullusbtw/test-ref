//
//  ProfileUIBuilder.swift
//  MovieCatalog
//
//  Created by валентин горин on 08.11.2025.
//
import UIKit

struct ProfileUIElements {
    let avatarImageView: UIImageView
    let nameTextProfile: UILabel
    let emailTextProfile: UILabel
    let emailTextField: UITextField
    let linkAvatarTextProfile: UILabel
    let linkAvatarProfile: UITextField
    let nameFullTextProfile: UILabel
    let nameTextField: UITextField
    let dateOfBirthdayTextProfile: UILabel
    let dateOfBirthdayTextField: UITextField
    let genderTextProfile: UILabel
    let genderContainer: UIView
    let maleButton: UIButton
    let femaleButton: UIButton
    let genderSeparator: UIView
    let logoutButton: UIButton
}

final class ProfileUIBuilder {
    func buildUIElements() -> ProfileUIElements {
        return ProfileUIElements(
            avatarImageView: createAvatarImageView(),
            nameTextProfile: createNameTextProfile(),
            emailTextProfile: createEmailTextProfile(),
            emailTextField: createEmailTextField(),
            linkAvatarTextProfile: createLinkAvatarTextProfile(),
            linkAvatarProfile: createLinkAvatarProfile(),
            nameFullTextProfile: createNameFullTextProfile(),
            nameTextField: createNameTextField(),
            dateOfBirthdayTextProfile: createDateOfBirthdayTextProfile(),
            dateOfBirthdayTextField: createDateOfBirthdayTextField(),
            genderTextProfile: createGenderTextProfile(),
            genderContainer: createGenderContainer(),
            maleButton: createMaleButton(),
            femaleButton: createFemaleButton(),
            genderSeparator: createGenderSeparator(),
            logoutButton: createLogoutButton()
        )
    }

    private func createAvatarImageView() -> UIImageView {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(named: "profile_screen_icon")
        return imageView
    }

    private func createNameTextProfile() -> UILabel {
        let nameProfile = UILabel()
        nameProfile.translatesAutoresizingMaskIntoConstraints = false
        nameProfile.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        nameProfile.textColor = .white
        return nameProfile
    }

    private func createEmailTextProfile() -> UILabel {
        let emailProfile = UILabel()
        emailProfile.translatesAutoresizingMaskIntoConstraints = false
        emailProfile.text = "E-mail"
        emailProfile.font = UIFont.systemFont(ofSize: 20, weight: .regular)
        emailProfile.textColor = .mainGray
        return emailProfile
    }

    private func createEmailTextField() -> UITextField {
        let emailTextView = UITextField()
        emailTextView.translatesAutoresizingMaskIntoConstraints = false
        emailTextView.backgroundColor = .mainBackground
        emailTextView.layer.cornerRadius = 8
        emailTextView.layer.masksToBounds = true
        emailTextView.layer.borderWidth = 1
        emailTextView.layer.borderColor = UIColor.mainGray.cgColor
        emailTextView.textColor = .mainOrange
        emailTextView.font = UIFont.systemFont(ofSize: 18, weight: .regular)

        let emailPaddingView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: 50))
        emailTextView.leftView = emailPaddingView
        emailTextView.leftViewMode = .always

        return emailTextView
    }

    private func createLinkAvatarTextProfile() -> UILabel {
        let linkAvatarText = UILabel()
        linkAvatarText.translatesAutoresizingMaskIntoConstraints = false
        linkAvatarText.text = "Ссылка на аватарку"
        linkAvatarText.font = UIFont.systemFont(ofSize: 20, weight: .regular)
        linkAvatarText.textColor = .mainGray
        return linkAvatarText
    }

    private func createLinkAvatarProfile() -> UITextField {
        let linkAvatarProfile = UITextField()
        linkAvatarProfile.translatesAutoresizingMaskIntoConstraints = false
        linkAvatarProfile.backgroundColor = .mainBackground
        linkAvatarProfile.layer.cornerRadius = 8
        linkAvatarProfile.layer.masksToBounds = true
        linkAvatarProfile.layer.borderWidth = 1
        linkAvatarProfile.layer.borderColor = UIColor.mainGray.cgColor
        linkAvatarProfile.textColor = .mainOrange
        linkAvatarProfile.font = UIFont.systemFont(ofSize: 18, weight: .regular)

        let linkAvatarPaddingView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: 50))
        linkAvatarProfile.leftView = linkAvatarPaddingView
        linkAvatarProfile.leftViewMode = .always

        return linkAvatarProfile
    }

    private func createNameFullTextProfile() -> UILabel {
        let nameFullText = UILabel()
        nameFullText.translatesAutoresizingMaskIntoConstraints = false
        nameFullText.text = "Имя"
        nameFullText.font = UIFont.systemFont(ofSize: 20, weight: .regular)
        nameFullText.textColor = .mainGray
        return nameFullText
    }

    private func createNameTextField() -> UITextField {
        let nameTextView = UITextField()
        nameTextView.translatesAutoresizingMaskIntoConstraints = false
        nameTextView.backgroundColor = .mainBackground
        nameTextView.layer.cornerRadius = 8
        nameTextView.layer.masksToBounds = true
        nameTextView.layer.borderWidth = 1
        nameTextView.layer.borderColor = UIColor.mainGray.cgColor
        nameTextView.textColor = .mainOrange
        nameTextView.font = UIFont.systemFont(ofSize: 18, weight: .regular)

        let namePaddingView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: 50))
        nameTextView.leftView = namePaddingView
        nameTextView.leftViewMode = .always

        return nameTextView
    }

    private func createDateOfBirthdayTextProfile() -> UILabel {
        let dateOfBirthdayText = UILabel()
        dateOfBirthdayText.translatesAutoresizingMaskIntoConstraints = false
        dateOfBirthdayText.text = "Дата рождения"
        dateOfBirthdayText.font = UIFont.systemFont(ofSize: 20, weight: .regular)
        dateOfBirthdayText.textColor = .mainGray
        return dateOfBirthdayText
    }

    private func createDateOfBirthdayTextField() -> UITextField {
        let dateOfBirthdayTextView = UITextField()
        dateOfBirthdayTextView.translatesAutoresizingMaskIntoConstraints = false
        dateOfBirthdayTextView.backgroundColor = .mainBackground
        dateOfBirthdayTextView.layer.cornerRadius = 8
        dateOfBirthdayTextView.layer.masksToBounds = true
        dateOfBirthdayTextView.layer.borderWidth = 1
        dateOfBirthdayTextView.layer.borderColor = UIColor.mainGray.cgColor
        dateOfBirthdayTextView.textColor = .mainOrange
        dateOfBirthdayTextView.font = UIFont.systemFont(ofSize: 18, weight: .regular)

        let dateOfBirthdayTextPaddingView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: 50))
        dateOfBirthdayTextView.leftView = dateOfBirthdayTextPaddingView
        dateOfBirthdayTextView.leftViewMode = .always

        return dateOfBirthdayTextView
    }

    private func createGenderTextProfile() -> UILabel {
        let genderText = UILabel()
        genderText.translatesAutoresizingMaskIntoConstraints = false
        genderText.text = "Пол"
        genderText.font = UIFont.systemFont(ofSize: 20, weight: .regular)
        genderText.textColor = .mainGray
        return genderText
    }

    private func createGenderContainer() -> UIView {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .mainBackground
        view.layer.cornerRadius = 8
        view.layer.masksToBounds = true
        view.layer.borderWidth = 1
        view.layer.borderColor = UIColor.mainGray.cgColor
        return view
    }

    private func createMaleButton() -> UIButton {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Мужчина", for: .normal)
        button.setTitleColor(.grayFaded, for: .normal)
        button.backgroundColor = .mainBackground
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        button.isUserInteractionEnabled = false
        return button
    }

    private func createFemaleButton() -> UIButton {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Женщина", for: .normal)
        button.setTitleColor(.grayFaded, for: .normal)
        button.backgroundColor = .mainBackground
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        button.isUserInteractionEnabled = false
        return button
    }

    private func createGenderSeparator() -> UIView {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .mainGray
        return view
    }

    private func createLogoutButton() -> UIButton {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Выйти из аккаунта", for: .normal)
        button.setTitleColor(.mainOrange, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .regular)
        return button
    }
}
