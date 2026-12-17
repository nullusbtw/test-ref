//
//  ProfileViewController.swift
//  MovieCatalog
//
//  Created by валентин горин on 08.10.2025.
//

import UIKit
import Alamofire
import KeychainSwift

final class ProfileViewController: UIViewController {

    private let keyChain = KeychainSwift()
    private let networkService = ProfileNetworkService()
    private let uiBuilder = ProfileUIBuilder()

    var avatarImageView: UIImageView!
    var nameTextProfile: UILabel!
    var emailTextProfile: UILabel!
    var emailTextField: UITextField!
    var linkAvatarTextProfile: UILabel!
    var linkAvatarProfile: UITextField!
    var nameFullTextProfile: UILabel!
    var nameTextField: UITextField!
    var dateOfBirthdayTextProfile: UILabel!
    var dateOfBirthdayTextField: UITextField!
    var genderTextProfile: UILabel!
    var genderContainer: UIView!
    var maleButton: UIButton!
    var femaleButton: UIButton!
    var genderSeparator: UIView!
    var logoutButton: UIButton!

    init() {
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init has not been realized")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        loadUserProfile()
        setup()
    }

    private func setup() {
        view.backgroundColor = .mainBackground
        setupUI()
        setupConstraints()
        disableTextFields()
    }

    private func setupUI() {
        let uiElements = uiBuilder.buildUIElements()

        avatarImageView = uiElements.avatarImageView
        nameTextProfile = uiElements.nameTextProfile
        emailTextProfile = uiElements.emailTextProfile
        emailTextField = uiElements.emailTextField
        linkAvatarTextProfile = uiElements.linkAvatarTextProfile
        linkAvatarProfile = uiElements.linkAvatarProfile
        nameFullTextProfile = uiElements.nameFullTextProfile
        nameTextField = uiElements.nameTextField
        dateOfBirthdayTextProfile = uiElements.dateOfBirthdayTextProfile
        dateOfBirthdayTextField = uiElements.dateOfBirthdayTextField
        genderTextProfile = uiElements.genderTextProfile
        genderContainer = uiElements.genderContainer
        maleButton = uiElements.maleButton
        femaleButton = uiElements.femaleButton
        genderSeparator = uiElements.genderSeparator
        logoutButton = uiElements.logoutButton

        view.addSubview(avatarImageView)
        view.addSubview(nameTextProfile)
        view.addSubview(emailTextProfile)
        view.addSubview(emailTextField)
        view.addSubview(linkAvatarTextProfile)
        view.addSubview(linkAvatarProfile)
        view.addSubview(nameFullTextProfile)
        view.addSubview(nameTextField)
        view.addSubview(dateOfBirthdayTextProfile)
        view.addSubview(dateOfBirthdayTextField)
        view.addSubview(genderTextProfile)
        view.addSubview(genderContainer)
        genderContainer.addSubview(maleButton)
        genderContainer.addSubview(femaleButton)
        genderContainer.addSubview(genderSeparator)
        view.addSubview(logoutButton)

        setupTargets()
    }

    private func setupTargets() {
        logoutButton.addTarget(self, action: #selector(logoutButtonTapped), for: .touchUpInside)
    }

    private func setupConstraints() {
        ProfileConstraints.setupConstraints(for: self)
    }

    @objc private func logoutButtonTapped() {
        showLogoutConfirmation()
    }
}

extension ProfileViewController {
    private func loadUserProfile() {
        networkService.loadUserProfile { [weak self] result in
            self?.handleProfileResult(result)
        }
    }

    private func handleProfileResult(_ result: Result<UserProfile, Error>) {
        switch result {
        case .success(let user):
            self.updateUI(with: user)
        case .failure(let error):
            if let afError = error as? AFError,
               let statusCode = afError.responseCode, statusCode == 401 {
                self.clearUserDataAndNavigateToLogin()
            } else {
                print("Error loading profile: \(error)")
            }
        }
    }

    private func performLogout() {
        networkService.performLogout { [weak self] in
            self?.clearUserDataAndNavigateToLogin()
        }
    }
}

extension ProfileViewController {
    func updateUI(with user: UserProfile) {
        nameTextProfile.text = user.nickName ?? "Пользователь"
        emailTextField.text = user.email
        linkAvatarProfile.text = user.avatarLink ?? "Не указана"
        nameTextField.text = user.name ?? "Не указано"

        if let birthDateString = user.birthDate {
            dateOfBirthdayTextField.text = formatDate(birthDateString)
        } else {
            dateOfBirthdayTextField.text = "Не указана"
        }

        updateGenderUI(gender: user.gender)
    }

    private func formatDate(_ dateString: String) -> String {
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        inputFormatter.locale = Locale(identifier: "en_US_POSIX")

        if let date = inputFormatter.date(from: dateString) {
            let outputFormatter = DateFormatter()
            outputFormatter.dateFormat = "dd.MM.yyyy"
            outputFormatter.locale = Locale(identifier: "ru_RU")
            return outputFormatter.string(from: date)
        }

        return dateString
    }

    func updateGenderUI(gender: Int?) {
        maleButton.backgroundColor = .mainBackground
        maleButton.setTitleColor(.grayFaded, for: .normal)
        femaleButton.backgroundColor = .mainBackground
        femaleButton.setTitleColor(.grayFaded, for: .normal)

        if let gender = gender {
            if gender == 0 {
                maleButton.backgroundColor = .mainOrange
                maleButton.setTitleColor(.white, for: .normal)
            } else if gender == 1 {
                femaleButton.backgroundColor = .mainOrange
                femaleButton.setTitleColor(.white, for: .normal)
            }
        }
    }

    private func showLogoutConfirmation() {
        let alert = UIAlertController(
            title: "Выход из аккаунта",
            message: "Вы уверены, что хотите выйти?",
            preferredStyle: .alert
        )

        let cancelAction = UIAlertAction(title: "Отмена", style: .cancel, handler: nil)
        let logoutAction = UIAlertAction(title: "Выйти", style: .destructive) { [weak self] _ in
            self?.performLogout()
        }

        alert.addAction(cancelAction)
        alert.addAction(logoutAction)

        present(alert, animated: true, completion: nil)
    }

    private func clearUserDataAndNavigateToLogin() {
        keyChain.delete("accesToken")

        let loginVC = LoginViewController()
        let navController = UINavigationController(rootViewController: loginVC)

        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first {
            window.rootViewController = navController
        }
    }

    private func disableTextFields() {
        let textFields = [emailTextField, linkAvatarProfile, nameTextField, dateOfBirthdayTextField]
        textFields.forEach { textField in
            textField?.isUserInteractionEnabled = false
        }
    }
}
