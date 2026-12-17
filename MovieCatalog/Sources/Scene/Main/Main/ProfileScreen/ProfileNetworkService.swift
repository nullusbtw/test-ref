//
//  ProfileNetworkService.swift
//  MovieCatalog
//
//  Created by валентин горин on 08.11.2025.
//

import Alamofire
import KeychainSwift
import Foundation

final class ProfileNetworkService {
    private let keyChain = KeychainSwift()

    func loadUserProfile(completion: @escaping (Result<UserProfile, Error>) -> Void) {
        guard let token = keyChain.get("accesToken") else {
            completion(.failure(AFError.explicitlyCancelled))
            return
        }

        let url = URL(string: "https://react-midterm.kreosoft.space/api/account/profile")!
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
                            let user = try JSONDecoder().decode(UserProfile.self, from: data)
                            completion(.success(user))
                        } catch {
                            completion(.failure(error))
                        }
                    default:
                        let error = AFError.responseValidationFailed(
                            reason: .unacceptableStatusCode(code: httpResponse.statusCode))
                        completion(.failure(error))
                    }
                case .failure(let error):
                    completion(.failure(error))
                }
            }
    }

    func performLogout(completion: @escaping () -> Void) {
        let url = URL(string: "https://react-midterm.kreosoft.space/api/account/logout")!

        AF.request(url, method: .post)
            .response { _ in
                completion()
            }
    }
}
