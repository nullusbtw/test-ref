//
//  RegisterViewController.swift
//  MovieCatalog
//
//  Created by валентин горин on 08.10.2025.
//

import UIKit
import Alamofire
import KeychainSwift

final class RegisterViewController: UIViewController {

    private static let loadingIndicatorTag = 999

    private let keyChain = KeychainSwift()
    private let networkService = RegisterNetworkService()
    private let validationService = RegisterValidationService()
    private let uiBuilder = RegisterUIBuilder()

    var loginTextField: UITextField!
    var emailTextField: UITextField!
    var nameTextField: UITextField!
    var passwordTextField: UITextField!
    var repeatPasswordTextField: UITextField!
    var dateOfBirthTextField: UITextField!
    var calendarButton: UIButton!
    var maleButton: UIButton!
    var femaleButton: UIButton!
    var registerButton: UIButton!
    var loginButton: UIButton!
    var imageView: UIImageView!
    var textRegestration: UILabel!
    var genderContainer: UIView!
    var genderSeparator: UIView!

    init() {
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init has not been realized")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.hidesBackButton = true
        setupUI()
        setupConstraints()
        setupHideKeyboardOnTap()
        setupTextField()
        setupTextFieldsObserver()
        updateRegisterButton(isEnabled: false)
        updateFieldsAppearance()
    }

    private func setupUI() {
        view.backgroundColor = .mainBackground

        let uiElements = uiBuilder.buildUIElements()

        imageView = uiElements.imageView
        textRegestration = uiElements.textRegestration
        loginTextField = uiElements.loginTextField
        emailTextField = uiElements.emailTextField
        nameTextField = uiElements.nameTextField
        passwordTextField = uiElements.passwordTextField
        repeatPasswordTextField = uiElements.repeatPasswordTextField
        dateOfBirthTextField = uiElements.dateOfBirthTextField
        calendarButton = uiElements.calendarButton
        genderContainer = uiElements.genderContainer
        maleButton = uiElements.maleButton
        femaleButton = uiElements.femaleButton
        genderSeparator = uiElements.genderSeparator
        registerButton = uiElements.registerButton
        loginButton = uiElements.loginButton

        view.addSubview(imageView)
        view.addSubview(textRegestration)
        view.addSubview(loginTextField)
        view.addSubview(emailTextField)
        view.addSubview(nameTextField)
        view.addSubview(passwordTextField)
        view.addSubview(repeatPasswordTextField)
        view.addSubview(dateOfBirthTextField)
        dateOfBirthTextField.addSubview(calendarButton)
        view.addSubview(genderContainer)
        genderContainer.addSubview(maleButton)
        genderContainer.addSubview(femaleButton)
        genderContainer.addSubview(genderSeparator)
        view.addSubview(registerButton)
        view.addSubview(loginButton)

        setupTargets()
    }

    private func setupTargets() {
        registerButton.addTarget(self, action: #selector(registerButtonTapped), for: .touchUpInside)
        loginButton.addTarget(self, action: #selector(loginButtonTapped), for: .touchUpInside)
        maleButton.addTarget(self, action: #selector(maleButtonTapped), for: .touchUpInside)
        femaleButton.addTarget(self, action: #selector(femaleButtonTapped), for: .touchUpInside)
        calendarButton.addTarget(self, action: #selector(calendarButtonTapped), for: .touchUpInside)

        if let datePicker = dateOfBirthTextField.inputView as? UIDatePicker {
            datePicker.addTarget(self, action: #selector(dateChanged(_:)), for: .valueChanged)
        }

        if let toolbar = dateOfBirthTextField.inputAccessoryView as? UIToolbar,
           let doneButton = toolbar.items?.last {
            doneButton.target = self
            doneButton.action = #selector(doneButtonTapped)
        }
    }

    private func setupConstraints() {
        RegisterConstraints.setupConstraints(for: self)
    }

    private func setupHideKeyboardOnTap() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }

    private func setupTextField() {
        let textFields = [loginTextField, emailTextField, nameTextField, passwordTextField, repeatPasswordTextField]

        for textField in textFields {
            textField?.delegate = self
            textField?.textColor = .mainGray
        }
    }

    @objc private func hideKeyboard() {
        view.endEditing(true)
    }

    private func setupTextFieldsObserver() {
        let textFields = [loginTextField, emailTextField, nameTextField, passwordTextField, repeatPasswordTextField]

        for textField in textFields {
            textField?.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
        }
    }

    @objc private func textFieldDidChange() {
        checkFormValidity()
        updateFieldsAppearance()
    }

    private func checkFormValidity() {
        let email = emailTextField.text ?? ""
        let passwordsMatch = passwordTextField.text == repeatPasswordTextField.text
        let passwordsNotEmpty = !(passwordTextField.text?.isEmpty ?? true)
        && !(repeatPasswordTextField.text?.isEmpty ?? true)
        let emailValid = validationService.isValidEmail(email) && !email.isEmpty

        let isFormValid = !(loginTextField.text?.isEmpty ?? true) &&
                         emailValid &&
                         !(nameTextField.text?.isEmpty ?? true) &&
                         passwordsNotEmpty &&
                         passwordsMatch &&
                         !(dateOfBirthTextField.text?.isEmpty ?? true) &&
                         (maleButton.layer.backgroundColor == UIColor.mainOrange.cgColor ||
                          femaleButton.layer.backgroundColor == UIColor.mainOrange.cgColor)

        updateRegisterButton(isEnabled: isFormValid)
    }

    private func updateRegisterButton(isEnabled: Bool) {
        if isEnabled {
            registerButton.backgroundColor = UIColor.mainOrange
            registerButton.setTitleColor(.white, for: .normal)
            registerButton.layer.borderColor = UIColor.mainOrange.cgColor
            registerButton.isEnabled = true
        } else {
            registerButton.backgroundColor = .mainBackground
            registerButton.setTitleColor(.mainOrange, for: .normal)
            registerButton.layer.borderColor = UIColor.mainGray.cgColor
            registerButton.isEnabled = false
        }
    }

    private func updateFieldsAppearance() {
        let passwordsMatch = passwordTextField.text == repeatPasswordTextField.text
        let passwordNotEmpty = !(passwordTextField.text?.isEmpty ?? true)
        let repeatPasswordNotEmpty = !(repeatPasswordTextField.text?.isEmpty ?? true)

        if passwordNotEmpty && repeatPasswordNotEmpty {
            if passwordsMatch {
                passwordTextField.layer.borderColor = UIColor.mainGray.cgColor
                repeatPasswordTextField.layer.borderColor = UIColor.mainGray.cgColor
            } else {
                passwordTextField.layer.borderColor = UIColor.red.cgColor
                repeatPasswordTextField.layer.borderColor = UIColor.red.cgColor
            }
        } else {
            passwordTextField.layer.borderColor = UIColor.mainGray.cgColor
            repeatPasswordTextField.layer.borderColor = UIColor.mainGray.cgColor
        }

        let email = emailTextField.text ?? ""
        let emailNotEmpty = !email.isEmpty

        if emailNotEmpty {
            if validationService.isValidEmail(email) {
                emailTextField.layer.borderColor = UIColor.mainGray.cgColor
            } else {
                emailTextField.layer.borderColor = UIColor.red.cgColor
            }
        } else {
            emailTextField.layer.borderColor = UIColor.mainGray.cgColor
        }
    }

    @objc private func registerButtonTapped() {
        guard let data = validateRegistrationData() else { return }

        showLoading(true, button: registerButton)
        networkService.performRegistration(with: data) { [weak self] result in
            self?.showLoading(false, button: self?.registerButton ?? UIButton())
            self?.handleRegistrationResult(result)
        }
    }

    private func validateRegistrationData() -> RegistrationData? {
        let inputData = RegistrationInputData(
            userName: loginTextField.text,
            name: nameTextField.text,
            email: emailTextField.text,
            password: passwordTextField.text,
            repeatPassword: repeatPasswordTextField.text,
            birthDateString: dateOfBirthTextField.text,
            isMaleSelected: maleButton.layer.backgroundColor == UIColor.mainOrange.cgColor,
            isFemaleSelected: femaleButton.layer.backgroundColor == UIColor.mainOrange.cgColor
        )

        return validationService.validateRegistrationData(
            inputData: inputData
        ) { [weak self] message in
            self?.showErrorAlert(message: message)
        }
    }

    private func handleRegistrationResult(_ result: Result<TokenModel, RegistrationError>) {
        switch result {
        case .success(let tokenModel):
            keyChain.set(tokenModel.token, forKey: "accesToken")
            let movieVC = TabBarController()
            navigationController?.setViewControllers([movieVC], animated: true)
        case .failure(let error):
            showErrorAlert(message: error.localizedDescription)
        }
    }

    private func showLoading(_ show: Bool, button: UIButton) {
        if show {
            let activityIndicator = UIActivityIndicatorView(style: .medium)
            activityIndicator.center = view.center
            activityIndicator.color = .mainOrange
            activityIndicator.startAnimating()
            activityIndicator.tag = Self.loadingIndicatorTag
            view.addSubview(activityIndicator)
            button.isEnabled = false
        } else {
            if let indicator = view.viewWithTag(Self.loadingIndicatorTag) as? UIActivityIndicatorView {
                indicator.stopAnimating()
                indicator.removeFromSuperview()
            }
            button.isEnabled = true
        }
    }

    private func showErrorAlert(message: String) {
        let alert = UIAlertController(title: "Ошибка", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    @objc private func loginButtonTapped() {
        navigationController?.popViewController(animated: false)
    }

    @objc private func maleButtonTapped() {
        maleButton.layer.backgroundColor = UIColor.mainOrange.cgColor
        maleButton.setTitleColor(.white, for: .normal)
        femaleButton.layer.backgroundColor = UIColor.mainBackground.cgColor
        femaleButton.setTitleColor(.mainGray, for: .normal)
        checkFormValidity()
    }

    @objc private func femaleButtonTapped() {
        femaleButton.layer.backgroundColor = UIColor.mainOrange.cgColor
        femaleButton.setTitleColor(.white, for: .normal)
        maleButton.layer.backgroundColor = UIColor.mainBackground.cgColor
        maleButton.setTitleColor(.mainGray, for: .normal)
        checkFormValidity()
    }

    @objc private func dateChanged(_ sender: UIDatePicker) {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy"
        dateOfBirthTextField.text = formatter.string(from: sender.date)
        dateOfBirthTextField.textColor = .mainOrange
    }

    @objc private func doneButtonTapped() {
        dateOfBirthTextField.resignFirstResponder()
    }

    @objc private func calendarButtonTapped() {
        dateOfBirthTextField.becomeFirstResponder()
    }
}

extension RegisterViewController: UITextFieldDelegate {
    func textField(_ textField: UITextField,
                   shouldChangeCharactersIn range: NSRange,
                   replacementString string: String) -> Bool {
        textField.textColor = .mainOrange
        return true
    }

    func textFieldDidEndEditing(_ textField: UITextField) {
        if textField.text?.isEmpty == true {
            textField.textColor = .mainGray
        }
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
