//
//   MainNetworkService.swift
//  MovieCatalog
//
//  Created by валентин горин on 08.11.2025.
//

import Alamofire
import KeychainSwift
import Foundation

final class MainNetworkService {
    private let keyChain = KeychainSwift()

    func loadFavorites(completion: @escaping (Result<[Movie], Error>) -> Void) {
        guard let token = keyChain.get("accesToken") else {
            completion(.failure(AFError.explicitlyCancelled))
            return
        }

        let url = URL(string: "https://react-midterm.kreosoft.space/api/favorites")!
        let headers: HTTPHeaders = [
            "Authorization": "Bearer \(token)"
        ]

        AF.request(url, method: .get, encoding: JSONEncoding.default, headers: headers)
            .responseData { response in
                switch response.result {
                case .success(let data):
                    guard let httpResponse = response.response else {
                        completion(.failure(AFError.explicitlyCancelled))
                        return
                    }

                    switch httpResponse.statusCode {
                    case 200...299:
                        do {
                            let favoritesResponse = try JSONDecoder().decode(FavoriteMoviesResponse.self, from: data)
                            completion(.success(favoritesResponse.movies))
                        } catch {
                            completion(.failure(error))
                        }
                    default:
                        let error = AFError.responseValidationFailed(reason:
                                .unacceptableStatusCode(code: httpResponse.statusCode))
                        completion(.failure(error))
                    }
                case .failure(let error):
                    completion(.failure(error))
                }
            }
    }

    func loadMovies(page: Int, completion: @escaping (Result<MovieResponse, Error>) -> Void) {
        guard let token = keyChain.get("accesToken") else {
            completion(.failure(AFError.explicitlyCancelled))
            return
        }

        let url = URL(string: "https://react-midterm.kreosoft.space/api/movies/\(page)")!
        let headers: HTTPHeaders = [
            "Authorization": "Bearer \(token)"
        ]

        AF.request(url, method: .get, encoding: JSONEncoding.default, headers: headers)
            .responseData { response in
                switch response.result {
                case .success(let data):
                    guard let httpResponse = response.response else {
                        completion(.failure(AFError.explicitlyCancelled))
                        return
                    }

                    switch httpResponse.statusCode {
                    case 200...299:
                        do {
                            let movieResponse = try JSONDecoder().decode(MovieResponse.self, from: data)
                            completion(.success(movieResponse))
                        } catch {
                            completion(.failure(error))
                        }
                    default:
                        let error = AFError.responseValidationFailed(reason:
                                .unacceptableStatusCode(code: httpResponse.statusCode))
                        completion(.failure(error))
                    }
                case .failure(let error):
                    completion(.failure(error))
                }
            }
    }

    func removeFromFavorites(movieId: String, completion: @escaping (Result<Void, Error>) -> Void) {
        guard let token = keyChain.get("accesToken") else {
            completion(.failure(AFError.explicitlyCancelled))
            return
        }

        let url = URL(string: "https://react-midterm.kreosoft.space/api/favorites/\(movieId)/delete")!
        let headers: HTTPHeaders = [
            "Authorization": "Bearer \(token)"
        ]

        AF.request(url, method: .delete, encoding: JSONEncoding.default, headers: headers)
            .response { response in
                switch response.result {
                case .success:
                    completion(.success(()))
                case .failure(let error):
                    completion(.failure(error))
                }
            }
    }
}
