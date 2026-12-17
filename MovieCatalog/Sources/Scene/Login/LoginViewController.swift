//
//  LoginViewController.swift
//  MovieCatalog
//
//  Created by валентин горин on 08.10.2025.
//

import UIKit
import Alamofire
import KeychainSwift

final class LoginViewController: UIViewController {

    private static let loadingIndicatorTag = 999

    private let keyChain = KeychainSwift()

    init () {
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init has not been realized")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.hidesBackButton = true
        setup()
        setupHideKeyboardOnTap()
        setupTextField()
        setupTextFieldsObserver()
        updateLoginButton(isEnabled: false)
    }

    private func setupHideKeyboardOnTap() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }

    @objc private func hideKeyboard() {
        view.endEditing(true)
    }

    private func setupTextField() {
        let textFields = [loginTextField, passwordTextField]

        for textField in textFields {
            textField.delegate = self
            textField.textColor = .mainGray
        }
    }

    private func setupTextFieldsObserver() {
        let textFields = [loginTextField, passwordTextField]

        for textField in textFields {
            textField.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
        }
    }

    @objc private func textFieldDidChange() {
        checkFormValidity()
    }

    private func checkFormValidity() {
        let isFormValid = !(loginTextField.text?.isEmpty ?? true) &&
                         !(passwordTextField.text?.isEmpty ?? true)

        updateLoginButton(isEnabled: isFormValid)
    }

    private func updateLoginButton(isEnabled: Bool) {
        if isEnabled {
            loginButton.backgroundColor = UIColor.mainOrange
            loginButton.setTitleColor(.white, for: .normal)
            loginButton.layer.borderColor = UIColor.mainOrange.cgColor
            loginButton.isEnabled = true
        } else {
            loginButton.backgroundColor = .mainBackground
            loginButton.setTitleColor(.mainOrange, for: .normal)
            loginButton.layer.borderColor = UIColor.mainGray.cgColor
            loginButton.isEnabled = false
        }
    }

    private func setup() {
        view.backgroundColor = .mainBackground
        setupUI()
        setupConstraints()
    }

    @objc private func loginButtonTapped() {
        guard let credentials = validateCredentials() else { return }

        showLoading(true)
        performLogin(username: credentials.username, password: credentials.password)
    }

    private func validateCredentials() -> (username: String, password: String)? {
        guard let username = loginTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines),
              !username.isEmpty else {
            showErrorAlert(message: "Введите логин")
            return nil
        }

        guard let password = passwordTextField.text, !password.isEmpty else {
            showErrorAlert(message: "Введите пароль")
            return nil
        }

        return (username, password)
    }

    private func showLoading(_ show: Bool) {
        if show {
            let activityIndicator = UIActivityIndicatorView(style: .medium)
            activityIndicator.center = view.center
            activityIndicator.color = .mainOrange
            activityIndicator.startAnimating()
            activityIndicator.tag = Self.loadingIndicatorTag
            view.addSubview(activityIndicator)
            loginButton.isEnabled = false
        } else {
            if let indicator = view.viewWithTag(Self.loadingIndicatorTag) as? UIActivityIndicatorView {
                indicator.stopAnimating()
                indicator.removeFromSuperview()
            }
            loginButton.isEnabled = true
        }
    }

    private func performLogin(username: String, password: String) {
        let url = URL(string: "https://react-midterm.kreosoft.space/api/account/login")!
        let parameters: [String: Any] = [
            "username": username,
            "password": password
        ]

        AF.request(
            url,
            method: .post,
            parameters: parameters,
            encoding: JSONEncoding.default
        ).responseData { [weak self] response in
            self?.showLoading(false)
            self?.handleLoginResponse(response)
        }
    }

    private func handleLoginResponse(_ response: AFDataResponse<Data>) {
        switch response.result {
        case .success(let data):
            guard let httpResponse = response.response else {
                showErrorAlert(message: "Нет ответа от сервера")
                return
            }

            switch httpResponse.statusCode {
            case 200...299:
                let token = try? JSONDecoder().decode(TokenModel.self, from: data)
                keyChain.set(token?.token ?? "", forKey: "accesToken")

                let movieVC = TabBarController()
                navigationController?.setViewControllers([movieVC], animated: true)
            case 400, 401:
                showErrorAlert(message: "Неверный логин или пароль")
            default:
                showErrorAlert(message: "Неизвестная ошибка сервера: \(httpResponse.statusCode)")
            }
        case .failure(let error):
            showErrorAlert(message: "Ошибка сети: \(error.localizedDescription)")
        }
    }

    private func showErrorAlert(message: String) {
        let alert = UIAlertController(title: "Ошибка", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    @objc private func registerButtonTapped() {
        let registVC = RegisterViewController()
        navigationController?.pushViewController(registVC, animated: false)
    }

    private lazy var imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "launch_icon")
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    private lazy var loginTextField: UITextField = {
        let loginTextView = UITextField()
        loginTextView.translatesAutoresizingMaskIntoConstraints = false
        loginTextView.backgroundColor = .mainBackground
        loginTextView.layer.cornerRadius = 8
        loginTextView.layer.masksToBounds = true
        loginTextView.layer.borderWidth = 1
        loginTextView.layer.borderColor = UIColor.mainGray.cgColor
        loginTextView.textColor = .white
        loginTextView.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        loginTextView.attributedPlaceholder = NSAttributedString(
            string: "Логин",
            attributes: [
                .foregroundColor: UIColor.grayFaded,
                .font: UIFont.systemFont(ofSize: 18, weight: .regular)
            ]
        )

        let loginPaddingView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: loginTextView.frame.height))
        loginTextView.leftView = loginPaddingView
        loginTextView.leftViewMode = .always

        return loginTextView
    }()

    private lazy var passwordTextField: UITextField = {
        let passwordTextView = UITextField()
        passwordTextView.translatesAutoresizingMaskIntoConstraints = false
        passwordTextView.backgroundColor = .mainBackground
        passwordTextView.layer.cornerRadius = 8
        passwordTextView.layer.masksToBounds = true
        passwordTextView.layer.borderWidth = 1
        passwordTextView.layer.borderColor = UIColor.mainGray.cgColor
        passwordTextView.textColor = .white
        passwordTextView.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        passwordTextView.attributedPlaceholder = NSAttributedString(
            string: "Пароль",
            attributes: [
                .foregroundColor: UIColor.grayFaded,
                .font: UIFont.systemFont(ofSize: 18, weight: .regular)
            ]
        )
        passwordTextView.isSecureTextEntry = true

        let passwordPaddingView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: passwordTextView.frame.height))
        passwordTextView.leftView = passwordPaddingView
        passwordTextView.leftViewMode = .always

        return passwordTextView
    }()

    private lazy var registerButton: UIButton = {
        let regButton = UIButton()
        regButton.setTitle("Регистрация", for: .normal)
        regButton.backgroundColor = .mainBackground
        regButton.setTitleColor(.mainOrange, for: .normal)
        regButton.translatesAutoresizingMaskIntoConstraints = false
        regButton.layer.cornerRadius = 4
        regButton.layer.masksToBounds = true
        regButton.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .regular)
        regButton.addTarget(self, action: #selector(registerButtonTapped), for: .touchUpInside)

        return regButton
    }()

    private lazy var loginButton: UIButton = {
        let logButton = UIButton()
        logButton.setTitle("Войти", for: .normal)
        logButton.backgroundColor = .mainBackground
        logButton.setTitleColor(.mainOrange, for: .normal)
        logButton.translatesAutoresizingMaskIntoConstraints = false
        logButton.layer.cornerRadius = 4
        logButton.layer.masksToBounds = true
        logButton.layer.borderWidth = 1
        logButton.layer.borderColor = UIColor.mainGray.cgColor
        logButton.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .regular)
        logButton.addTarget(self, action: #selector(loginButtonTapped), for: .touchUpInside)

        return logButton
    }()

    private func setupUI() {
        view.addSubview(imageView)
        view.addSubview(loginTextField)
        view.addSubview(passwordTextField)
        view.addSubview(loginButton)
        view.addSubview(registerButton)
    }

    private func setupConstraints() {
        NSLayoutConstraint.activate([
            imageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            imageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: -10),
            imageView.widthAnchor.constraint(equalToConstant: 250),
            imageView.heightAnchor.constraint(equalToConstant: 170),

            loginTextField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loginTextField.bottomAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 165),
            loginTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            loginTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            loginTextField.heightAnchor.constraint(equalToConstant: 50),

            passwordTextField.topAnchor.constraint(equalTo: loginTextField.bottomAnchor, constant: 20),
            passwordTextField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            passwordTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            passwordTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            passwordTextField.heightAnchor.constraint(equalToConstant: 50),

            loginButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loginButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -60),
            loginButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            loginButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            loginButton.heightAnchor.constraint(equalToConstant: 50),

            registerButton.topAnchor.constraint(equalTo: loginButton.bottomAnchor, constant: 2),
            registerButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            registerButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            registerButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            registerButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
}

extension LoginViewController: UITextFieldDelegate {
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
