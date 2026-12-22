//
//  RegisterValidationServiceTests.swift
//  MovieCatalogTests
//
//  Тесты метода RegisterValidationService.validateRegistrationData.
//  Приемы тестирования - Макконнелл, "Совершенный код", глава 22.3.
//

import XCTest
@testable import MovieCatalog

// Мок для замыкания onError: считает вызовы и запоминает сообщения.
private final class OnErrorSpy {
    private(set) var messages: [String] = []

    var callCount: Int { messages.count }
    var lastMessage: String? { messages.last }

    func record(_ message: String) {
        messages.append(message)
    }
}

@MainActor
final class RegisterValidationServiceTests: XCTestCase {

    private var service: RegisterValidationService!
    private var errorSpy: OnErrorSpy!

    override func setUp() {
        super.setUp()
        service = RegisterValidationService()
        errorSpy = OnErrorSpy()
    }

    override func tearDown() {
        service = nil
        errorSpy = nil
        super.tearDown()
    }

    // MARK: - Помощники

    private func makeInput(
        userName: String? = "valentin",
        name: String? = "Валентин",
        email: String? = "valentin@mail.ru",
        password: String? = "qwerty123",
        repeatPassword: String? = "qwerty123",
        birthDateString: String? = "15.03.2000",
        isMaleSelected: Bool = true,
        isFemaleSelected: Bool = false
    ) -> RegistrationInputData {
        RegistrationInputData(
            userName: userName,
            name: name,
            email: email,
            password: password,
            repeatPassword: repeatPassword,
            birthDateString: birthDateString,
            isMaleSelected: isMaleSelected,
            isFemaleSelected: isFemaleSelected
        )
    }

    private func validate(_ input: RegistrationInputData) -> RegistrationData? {
        service.validateRegistrationData(inputData: input, onError: errorSpy.record)
    }

    /// Переводит дату из ответа (ISO 8601) обратно в "dd.MM.yyyy" в текущем часовом поясе.
    private func displayDate(fromISO isoString: String) -> String? {
        let isoFormatter = ISO8601DateFormatter()
        isoFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        guard let date = isoFormatter.date(from: isoString) else { return nil }
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy"
        return formatter.string(from: date)
    }

    // MARK: - 1. Структурированное базисное тестирование (основной путь без ошибок)

    func test_validData_returnsRegistrationDataWithoutErrors() {
        let result = validate(makeInput())

        XCTAssertNotNil(result)
        XCTAssertEqual(result?.userName, "valentin")
        XCTAssertEqual(result?.name, "Валентин")
        XCTAssertEqual(result?.email, "valentin@mail.ru")
        XCTAssertEqual(result?.password, "qwerty123")
        XCTAssertEqual(result?.gender, 0)
        XCTAssertEqual(errorSpy.callCount, 0)
    }

    // MARK: - 2. Тестирование потоков данных (значения проходят через обрезку пробелов)

    func test_fieldsWithSpaces_areTrimmedInResult() {
        let input = makeInput(userName: "  valentin  ", name: "\nВалентин\t", email: " valentin@mail.ru ")

        let result = validate(input)

        XCTAssertEqual(result?.userName, "valentin")
        XCTAssertEqual(result?.name, "Валентин")
        XCTAssertEqual(result?.email, "valentin@mail.ru")
    }

    // MARK: - 3. Разделение на классы эквивалентности (пол)

    func test_femaleSelected_returnsGenderOne() {
        let result = validate(makeInput(isMaleSelected: false, isFemaleSelected: true))

        XCTAssertEqual(result?.gender, 1)
        XCTAssertEqual(errorSpy.callCount, 0)
    }

    func test_genderNotSelected_returnsNilWithError() {
        let result = validate(makeInput(isMaleSelected: false, isFemaleSelected: false))

        XCTAssertNil(result)
        XCTAssertEqual(errorSpy.lastMessage, "Выберите пол")
    }

    // MARK: - 4. Классы плохих данных (пустые и отсутствующие поля)

    func test_nilUserName_returnsNilWithLoginError() {
        let result = validate(makeInput(userName: nil))

        XCTAssertNil(result)
        XCTAssertEqual(errorSpy.lastMessage, "Введите логин")
    }

    func test_emptyName_returnsNilWithNameError() {
        let result = validate(makeInput(name: ""))

        XCTAssertNil(result)
        XCTAssertEqual(errorSpy.lastMessage, "Введите имя")
    }

    func test_emptyEmail_returnsNilWithEmailError() {
        let result = validate(makeInput(email: ""))

        XCTAssertNil(result)
        XCTAssertEqual(errorSpy.lastMessage, "Введите email")
    }

    func test_emptyRepeatPassword_returnsNilWithPasswordError() {
        let result = validate(makeInput(repeatPassword: ""))

        XCTAssertNil(result)
        XCTAssertEqual(errorSpy.lastMessage, "Введите пароль")
    }

    func test_emptyBirthDate_returnsNilWithBirthDateError() {
        let result = validate(makeInput(birthDateString: ""))

        XCTAssertNil(result)
        XCTAssertEqual(errorSpy.lastMessage, "Введите дату рождения")
    }

    func test_birthDateInWrongFormat_returnsNilWithIncorrectDateError() {
        let result = validate(makeInput(birthDateString: "2000-03-15"))

        XCTAssertNil(result)
        XCTAssertEqual(errorSpy.lastMessage, "Введите корректную дату рождения")
    }

    // MARK: - 5. Анализ граничных условий

    func test_passwordsDifferByOneCharacter_returnsNilWithMismatchError() {
        let result = validate(makeInput(password: "qwerty123", repeatPassword: "qwerty124"))

        XCTAssertNil(result)
        XCTAssertEqual(errorSpy.lastMessage, "Пароли не совпадают")
    }

    func test_leapDay_inLeapYear_isValid() {
        let result = validate(makeInput(birthDateString: "29.02.2000"))

        XCTAssertNotNil(result)
        XCTAssertEqual(errorSpy.callCount, 0)
    }

    func test_leapDay_inNonLeapYear_isInvalid() {
        let result = validate(makeInput(birthDateString: "29.02.2001"))

        XCTAssertNil(result)
        XCTAssertEqual(errorSpy.lastMessage, "Введите корректную дату рождения")
    }

    // MARK: - 6. Угадывание ошибок

    func test_userNameOfOnlySpaces_isTreatedAsEmpty() {
        let result = validate(makeInput(userName: "   "))

        XCTAssertNil(result)
        XCTAssertEqual(errorSpy.lastMessage, "Введите логин")
    }

    func test_passwordWithSpaces_isNotTrimmed() {
        let result = validate(makeInput(password: " qwerty ", repeatPassword: " qwerty "))

        XCTAssertEqual(result?.password, " qwerty ")
    }

    // MARK: - 7. Тесты, удобные для проверки вручную (известная дата)

    func test_birthDate_isConvertedToISOAndMeansSameDay() throws {
        let result = validate(makeInput(birthDateString: "15.03.2000"))

        let isoDate = try XCTUnwrap(result?.birthDate)
        XCTAssertEqual(displayDate(fromISO: isoDate), "15.03.2000")
    }

    // MARK: - 8. Мок: проверка взаимодействия с onError

    func test_severalInvalidFields_reportsOnlyFirstErrorOnce() {
        let input = makeInput(userName: "", name: "", email: "", isMaleSelected: false)

        _ = validate(input)

        XCTAssertEqual(errorSpy.callCount, 1)
        XCTAssertEqual(errorSpy.messages, ["Введите логин"])
    }
}
