//
//  MovieDetailViewModel.swift
//  MovieCatalog
//
//  Created by валентин горин on 07.11.2025.
//

import SwiftUI
import Combine
import KeychainSwift
import Alamofire

class MovieDetailViewModel: ObservableObject {
    @Published var movie: Movie?
    @Published var isFavorite = false
    @Published var isLoading = false
    @Published var error: String?

    private let keychain = KeychainSwift()

    func loadMovie(movieId: String) {
        guard let token = keychain.get("accesToken") else {
            print("Token not found")
            error = "Требуется авторизация"
            return
        }

        isLoading = true
        error = nil

        let url = URL(string: "https://react-midterm.kreosoft.space/api/movies/details/\(movieId)")!
        let headers: HTTPHeaders = [
            "Authorization": "Bearer \(token)",
            "Accept": "application/json"
        ]

        print("Loading movie details for ID: \(movieId)")

        AF.request(url, method: .get, headers: headers)
            .validate()
            .responseData { [weak self] response in
                guard let self = self else { return }
                self.isLoading = false

                switch response.result {
                case .success(let data):
                    do {
                        let movie = try JSONDecoder().decode(Movie.self, from: data)
                        DispatchQueue.main.async {
                            self.movie = movie
                            self.checkIfFavorite(movieId: movieId)
                            print("Movie loaded successfully: \(movie.name)")
                        }
                    } catch {
                        print("Error decoding movie: \(error.localizedDescription)")
                        DispatchQueue.main.async {
                            self.error = "Ошибка декодирования данных"
                        }
                    }

                case .failure(let error):
                    print("Error loading movie details: \(error.localizedDescription)")
                    DispatchQueue.main.async {
                        self.error = "Ошибка загрузки данных фильма"
                    }

                    if let responseCode = error.responseCode, responseCode == 401 {
                        self.clearUserDataAndNavigateToLogin()
                    }
                }
            }
    }

    func toggleFavorite() {
        guard let movie = movie else { return }

        if isFavorite {
            removeFromFavorites(movieId: movie.id)
        } else {
            addToFavorites(movieId: movie.id)
        }
    }

    private func addToFavorites(movieId: String) {
        guard let token = keychain.get("accesToken") else {
            error = "Требуется авторизация"
            return
        }

        let url = URL(string: "https://react-midterm.kreosoft.space/api/favorites/\(movieId)/add")!
        let headers: HTTPHeaders = [
            "Authorization": "Bearer \(token)"
        ]

        AF.request(url, method: .post, headers: headers)
            .validate()
            .response { [weak self] response in
                DispatchQueue.main.async {
                    switch response.result {
                    case .success:
                        self?.isFavorite = true
                        print("Movie added to favorites")

                    case .failure(let error):
                        print("Error adding to favorites: \(error.localizedDescription)")
                        self?.error = "Ошибка добавления в избранное"
                    }
                }
            }
    }

    private func removeFromFavorites(movieId: String) {
        guard let token = keychain.get("accesToken") else {
            error = "Требуется авторизация"
            return
        }

        let url = URL(string: "https://react-midterm.kreosoft.space/api/favorites/\(movieId)/delete")!
        let headers: HTTPHeaders = [
            "Authorization": "Bearer \(token)"
        ]

        AF.request(url, method: .delete, headers: headers)
            .validate()
            .response { [weak self] response in
                DispatchQueue.main.async {
                    switch response.result {
                    case .success:
                        self?.isFavorite = false
                        print("Movie removed from favorites")

                    case .failure(let error):
                        print("Error removing from favorites: \(error.localizedDescription)")
                        self?.error = "Ошибка удаления из избранного"
                    }
                }
            }
    }

    private func checkIfFavorite(movieId: String) {
        guard let token = keychain.get("accesToken") else { return }

        let url = URL(string: "https://react-midterm.kreosoft.space/api/favorites")!
        let headers: HTTPHeaders = [
            "Authorization": "Bearer \(token)"
        ]

        AF.request(url, method: .get, headers: headers)
            .validate()
            .responseData { [weak self] response in
                switch response.result {
                case .success(let data):
                    do {
                        let favoritesResponse = try JSONDecoder().decode(FavoriteMoviesResponse.self, from: data)
                        DispatchQueue.main.async {
                            self?.isFavorite = favoritesResponse.movies.contains { $0.id == movieId }
                            print("Is favorite: \(self?.isFavorite ?? false)")
                        }
                    } catch {
                        print("Error decoding favorites: \(error.localizedDescription)")
                    }

                case .failure(let error):
                    print("Error checking favorites: \(error.localizedDescription)")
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
