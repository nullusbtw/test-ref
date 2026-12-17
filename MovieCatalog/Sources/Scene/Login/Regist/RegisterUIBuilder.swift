//
//  RegisterUIBuilder.swift
//  MovieCatalog
//
//  Created by валентин горин on 08.11.2025.
//

import UIKit

struct RegisterUIElements {
    let imageView: UIImageView
    let textRegestration: UILabel
    let loginTextField: UITextField
    let emailTextField: UITextField
    let nameTextField: UITextField
    let passwordTextField: UITextField
    let repeatPasswordTextField: UITextField
    let dateOfBirthTextField: UITextField
    let calendarButton: UIButton
    let genderContainer: UIView
    let maleButton: UIButton
    let femaleButton: UIButton
    let genderSeparator: UIView
    let registerButton: UIButton
    let loginButton: UIButton
}

final class RegisterUIBuilder {

    func buildUIElements() -> RegisterUIElements {
        return RegisterUIElements(
            imageView: createImageView(),
            textRegestration: createTextRegestration(),
            loginTextField: createLoginTextField(),
            emailTextField: createEmailTextField(),
            nameTextField: createNameTextField(),
            passwordTextField: createPasswordTextField(),
            repeatPasswordTextField: createRepeatPasswordTextField(),
            dateOfBirthTextField: createDateOfBirthTextField(),
            calendarButton: createCalendarButton(),
            genderContainer: createGenderContainer(),
            maleButton: createMaleButton(),
            femaleButton: createFemaleButton(),
            genderSeparator: createGenderSeparator(),
            registerButton: createRegisterButton(),
            loginButton: createLoginButton()
        )
    }

    private func createImageView() -> UIImageView {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "launch_icon")
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }

    private func createTextRegestration() -> UILabel {
        let textRegestration = UILabel()
        textRegestration.translatesAutoresizingMaskIntoConstraints = false
        textRegestration.text = "Регистрация"
        textRegestration.font = UIFont.systemFont(ofSize: 32, weight: .bold)
        textRegestration.textColor = UIColor.mainOrange
        return textRegestration
    }

    private func createLoginTextField() -> UITextField {
        return createTextField(placeholder: "Логин")
    }

    private func createEmailTextField() -> UITextField {
        return createTextField(placeholder: "Email")
    }

    private func createNameTextField() -> UITextField {
        return createTextField(placeholder: "Имя")
    }

    private func createPasswordTextField() -> UITextField {
        let textField = createTextField(placeholder: "Пароль")
        textField.isSecureTextEntry = true
        return textField
    }

    private func createRepeatPasswordTextField() -> UITextField {
        let textField = createTextField(placeholder: "Подтвердите пароль")
        textField.isSecureTextEntry = true
        return textField
    }

    private func createTextField(placeholder: String) -> UITextField {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.backgroundColor = .mainBackground
        textField.layer.cornerRadius = 8
        textField.layer.masksToBounds = true
        textField.layer.borderWidth = 1
        textField.layer.borderColor = UIColor.mainGray.cgColor
        textField.textColor = .mainGray
        textField.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        textField.attributedPlaceholder = NSAttributedString(
            string: placeholder,
            attributes: [
                .foregroundColor: UIColor.grayFaded,
                .font: UIFont.systemFont(ofSize: 18, weight: .regular)
            ]
        )

        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: textField.frame.height))
        textField.leftView = paddingView
        textField.leftViewMode = .always

        return textField
    }

    private func createDateOfBirthTextField() -> UITextField {
        let dateOfBirthTextView = UITextField()
        dateOfBirthTextView.translatesAutoresizingMaskIntoConstraints = false
        dateOfBirthTextView.backgroundColor = .mainBackground
        dateOfBirthTextView.layer.cornerRadius = 8
        dateOfBirthTextView.layer.masksToBounds = true
        dateOfBirthTextView.layer.borderWidth = 1
        dateOfBirthTextView.layer.borderColor = UIColor.mainGray.cgColor
        dateOfBirthTextView.textColor = .mainGray
        dateOfBirthTextView.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        dateOfBirthTextView.attributedPlaceholder = NSAttributedString(
            string: "Дата рождения",
            attributes: [
                .foregroundColor: UIColor.grayFaded,
                .font: UIFont.systemFont(ofSize: 18, weight: .regular)
            ]
        )

        let datePicker = UIDatePicker()
        datePicker.datePickerMode = .date
        datePicker.preferredDatePickerStyle = .wheels
        datePicker.tintColor = .mainOrange

        if #available(iOS 14.0, *) {
            datePicker.preferredDatePickerStyle = .inline
            datePicker.tintColor = .mainOrange
            datePicker.backgroundColor = .calendar
            datePicker.setValue(UIColor.mainOrange, forKeyPath: "textColor")
            datePicker.maximumDate = Date()
        }

        let toolbar = UIToolbar()
        toolbar.sizeToFit()
        toolbar.barTintColor = .mainOrange
        toolbar.tintColor = .mainOrange

        let doneButton = UIBarButtonItem(title: "Готово",
                                         style: .done,
                                         target: nil,
                                         action: nil)
        doneButton.tintColor = .white
        let flexibleSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        toolbar.setItems([flexibleSpace, doneButton], animated: true)
        dateOfBirthTextView.inputAccessoryView = toolbar

        let dateOfBirthPaddingView = UIView(frame: CGRect(x: 0,
                                                          y: 0,
                                                          width: 16,
                                                          height: dateOfBirthTextView.frame.height))
        dateOfBirthTextView.leftView = dateOfBirthPaddingView
        dateOfBirthTextView.leftViewMode = .always

        return dateOfBirthTextView
    }

    private func createCalendarButton() -> UIButton {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        let calendarImage = UIImage(named: "calendar_icon")
        button.setImage(calendarImage, for: .normal)
        button.tintColor = .mainGray
        return button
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
        button.setTitleColor(.mainGray, for: .normal)
        button.backgroundColor = .mainBackground
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        return button
    }

    private func createFemaleButton() -> UIButton {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Женщина", for: .normal)
        button.setTitleColor(.mainGray, for: .normal)
        button.backgroundColor = .mainBackground
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        return button
    }

    private func createGenderSeparator() -> UIView {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .mainGray
        return view
    }

    private func createRegisterButton() -> UIButton {
        let regButton = UIButton()
        regButton.setTitle("Зарегестрироватсья", for: .normal)
        regButton.backgroundColor = .mainBackground
        regButton.setTitleColor(.mainOrange, for: .normal)
        regButton.translatesAutoresizingMaskIntoConstraints = false
        regButton.layer.cornerRadius = 4
        regButton.layer.masksToBounds = true
        regButton.layer.borderWidth = 1
        regButton.layer.borderColor = UIColor.mainGray.cgColor
        regButton.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .regular)
        return regButton
    }

    private func createLoginButton() -> UIButton {
        let logButton = UIButton()
        logButton.setTitle("У меня уже есть аккаунт", for: .normal)
        logButton.backgroundColor = .mainBackground
        logButton.setTitleColor(.mainOrange, for: .normal)
        logButton.translatesAutoresizingMaskIntoConstraints = false
        logButton.layer.cornerRadius = 4
        logButton.layer.masksToBounds = true
        logButton.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .regular)
        return logButton
    }
}
