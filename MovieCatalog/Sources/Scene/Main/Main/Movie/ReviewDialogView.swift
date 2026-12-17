//
//  ReviewDialogView.swift
//  MovieCatalog
//
//  Created by валентин горин on 07.11.2025.
//

import SwiftUI
import Alamofire
import KeychainSwift

struct ReviewDialogView: View {
    let movieId: String
    let review: Review?
    let onSave: (String, Int, Bool) -> Void
    let onDelete: (() -> Void)?
    @Environment(\.dismiss) private var dismiss

    @State private var reviewText: String
    @State private var rating: Int
    @State private var isAnonymous: Bool
    @State private var isLoading: Bool = false
    @State private var error: String?
    @State private var showDeleteConfirmation = false

    private let keychain = KeychainSwift()

    init(movieId: String, review: Review? = nil,
         onSave: @escaping (String, Int, Bool) -> Void, onDelete: (() -> Void)? = nil) {
        self.movieId = movieId
        self.review = review
        self.onSave = onSave
        self.onDelete = onDelete
        _reviewText = State(initialValue: review?.reviewText ?? "")
        _rating = State(initialValue: review?.rating ?? 5)
        _isAnonymous = State(initialValue: review?.isAnonymous ?? false)
    }

    var body: some View {
        NavigationView {
            ZStack {
                Color.grayIconSelectioncolor.ignoresSafeArea()

                Form {

                    Section {
                        HStack {
                            ForEach(1...10, id: \.self) { star in
                                ZStack {

                                    if star <= rating {
                                        Circle()
                                            .fill(Color.mainOrange)
                                            .frame(width: 28, height: 28)
                                    }

                                    Image(systemName: star <= rating ? "star.fill" : "star")
                                        .foregroundColor(star <= rating ? .white : .mainOrange)
                                        .font(.system(size: 16))
                                }
                                .onTapGesture {
                                    rating = star
                                }
                            }
                        }
                    }
                    .listRowBackground(Color.grayIconSelectioncolor)

                    Section {
                        ZStack(alignment: .topLeading) {
                            TextEditor(text: $reviewText)
                                .frame(height: 120)
                                .cornerRadius(8)
                                .background(Color.white)
                                .cornerRadius(6)

                            if reviewText.isEmpty {
                                Text("Отзыв")
                                    .foregroundColor(.grayCollection)
                                    .padding(.top, 8)
                                    .padding(.leading, 5)
                            }
                        }
                    }
                    .listRowBackground(Color.grayIconSelectioncolor)

                    Section {
                        HStack {
                            Text("Анонимный отзыв")
                                .foregroundColor(.white)

                            Spacer()

                            Button {
                                isAnonymous.toggle()
                            } label: {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 4)
                                        .stroke(Color.white, lineWidth: 2)
                                        .background(Color.grayIconSelectioncolor)
                                        .frame(width: 24, height: 24)

                                    if isAnonymous {
                                        Image(systemName: "checkmark")
                                            .foregroundColor(.mainOrange)
                                            .font(.system(size: 16, weight: .bold))
                                    }
                                }
                            }
                        }
                    }
                    .listRowBackground(Color.grayIconSelectioncolor)

                    Section {
                        VStack(spacing: 12) {

                            Button("Сохранить") {
                                submitReview()
                            }
                            .foregroundColor(.white)
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.mainOrange)
                            .cornerRadius(8)
                            .disabled(reviewText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || isLoading)

                            if review != nil {
                                Button("Удалить отзыв") {
                                    showDeleteConfirmation = true
                                }
                                .foregroundColor(.red)
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.clear)
                                .border(Color.red, width: 1)
                                .cornerRadius(8)
                            }

                            Button("Отмена") {
                                dismiss()
                            }
                            .foregroundColor(.mainOrange)
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.clear)
                            .border(Color.white, width: 1)
                        }
                    }
                    .listRowBackground(Color.grayIconSelectioncolor)
                }
                .scrollContentBackground(.hidden)

                if isLoading {
                    Color.black.opacity(0.3).ignoresSafeArea()
                    ProgressView()
                        .scaleEffect(1.5)
                        .progressViewStyle(CircularProgressViewStyle(tint: .mainOrange))
                }
            }

            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(review == nil ? "Оставить отзыв" : "Редактировать отзыв")
                        .foregroundColor(.white)
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .navigationBarBackButtonHidden(true)
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Color.grayIconSelectioncolor, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .alert("Удалить отзыв?", isPresented: $showDeleteConfirmation) {
                Button("Отмена", role: .cancel) { }
                Button("Удалить", role: .destructive) {
                    deleteReview()
                }
            } message: {
                Text("Вы уверены, что хотите удалить этот отзыв? Это действие нельзя отменить.")
            }
        }
    }

    private func submitReview() {
        guard let token = keychain.get("accesToken") else {
            error = "Требуется авторизация"
            return
        }

        isLoading = true
        error = nil

        let url: URL
        let method: HTTPMethod

        if let review = review {
            url = URL(string: "https://react-midterm.kreosoft.space/api/movie/\(movieId)/review/\(review.id)/edit")!
            method = .put
        } else {
            url = URL(string: "https://react-midterm.kreosoft.space/api/movie/\(movieId)/review/add")!
            method = .post
        }

        let headers: HTTPHeaders = [
            "Authorization": "Bearer \(token)",
            "Content-Type": "application/json"
        ]

        let parameters: [String: Any] = [
            "reviewText": reviewText,
            "rating": rating,
            "isAnonymous": isAnonymous
        ]

        AF.request(url, method: method, parameters: parameters, encoding: JSONEncoding.default, headers: headers)
            .validate()
            .response { response in
                isLoading = false

                switch response.result {
                case .success:
                    onSave(reviewText, rating, isAnonymous)
                    dismiss()

                case .failure(let error):
                    self.error = "Ошибка отправки отзыва: \(error.localizedDescription)"

                    if let responseCode = error.responseCode, responseCode == 401 {
                        clearUserDataAndNavigateToLogin()
                    }
                }
            }
    }

    private func deleteReview() {
        guard let review = review, let token = keychain.get("accesToken") else {
            error = "Требуется авторизация"
            return
        }

        isLoading = true
        error = nil

        let url = URL(string: "https://react-midterm.kreosoft.space/api/movie/\(movieId)/review/\(review.id)/delete")!
        let headers: HTTPHeaders = [
            "Authorization": "Bearer \(token)"
        ]

        AF.request(url, method: .delete, headers: headers)
            .validate()
            .response { response in
                isLoading = false

                switch response.result {
                case .success:
                    onDelete?()
                    dismiss()

                case .failure(let error):
                    self.error = "Ошибка удаления отзыва: \(error.localizedDescription)"

                    if let responseCode = error.responseCode, responseCode == 401 {
                        clearUserDataAndNavigateToLogin()
                    }
                }
            }
    }

    private func clearUserDataAndNavigateToLogin() {
        keychain.delete("accesToken")

        DispatchQueue.main.async {
            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let window = windowScene.windows.first {
                let loginVC = LoginViewController()
                let navController = UINavigationController(rootViewController: loginVC)
                window.rootViewController = navController
            }
        }
    }
}
