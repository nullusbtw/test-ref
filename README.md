Некорректные наименования

---

<h2>Описание недостатка:</h2>

Некорректные наименования: опечатки в именах, дезинформирующие имена (тип в имени не совпадает с реальным типом), имена, которые не передают назначение элемента.

<h2>Что плохого?:</h2>

Имена должны передавать намерения. Опечатки мешают поиску по коду, а дезинформирующие имена заставляют читателя проверять тип и место использования каждой переменной. Несогласованные имена (рядом `showMainScreen` и `showLoginScrene`) повышают риск ошибки при вызове и изменении кода.

<h2>Примеры</h2>

<details>
<summary>Пример 1. SceneDelegate.swift:24, 35 — опечатка showLoginScrene</summary>

```swift
showLoginScrene()
...
func showLoginScrene() {
```

Опечатка `Screne` вместо `Screen`. Метод не находится поиском по слову `Screen`, а рядом есть `showMainScreen()` с правильным написанием — имена несогласованы.

</details>

<details>
<summary>Пример 2. RegisterUIBuilder.swift:12, 58 — textRegestration</summary>

```swift
let textRegestration: UILabel
...
let textRegestration = UILabel()
textRegestration.text = "Регистрация"
```

Опечатка (`Regestration`), и имя `text…` не говорит, что это заголовок экрана. Опечатка размножена по `RegisterUIBuilder`, `RegisterViewController` и `RegisterConstraints`, по слову `Registration` элемент не найти.

</details>

<details>
<summary>Пример 3. LoginViewController.swift:194, 219 — loginTextView / passwordTextView для UITextField</summary>

```swift
private lazy var loginTextField: UITextField = {
    let loginTextView = UITextField()
    ...
private lazy var passwordTextField: UITextField = {
    let passwordTextView = UITextField()
```

Дезинформация: суффикс `TextView` у объекта типа `UITextField`. `UITextView` — другой класс UIKit (многострочный текст). Один и тот же объект в одном замыкании называется по-разному: `loginTextField` и `loginTextView`.

</details>

<details>
<summary>Пример 4. ProfileViewController.swift:19–28 — поля …TextProfile</summary>

```swift
var nameTextProfile: UILabel!
var emailTextProfile: UILabel!
var linkAvatarTextProfile: UILabel!
var linkAvatarProfile: UITextField!
var nameFullTextProfile: UILabel!
var dateOfBirthdayTextProfile: UILabel!
var genderTextProfile: UILabel!
```

Суффикс `…Profile` повторяет название класса и не несёт информации. `linkAvatarProfile` — поле ввода, но по имени это не понять; `nameTextProfile` (никнейм) и `nameFullTextProfile` (подпись «Имя») легко перепутать. Имена не согласованы с соседними полями `emailTextField`, `nameTextField`.

</details>

<h2>Почему мог появиться?</h2>

Имена придумывались «на ходу» при вёрстке экранов, без единого соглашения; опечатки копировались автодополнением.
