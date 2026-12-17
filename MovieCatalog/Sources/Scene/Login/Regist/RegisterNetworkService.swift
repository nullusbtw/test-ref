//
//  RegisterNetworkService.swift
//  MovieCatalog
//
//  Created by валентин горин on 08.11.2025.
//

import Alamofire
import Foundation

final class RegisterNetworkService {

    private let baseURL = "https://react-midterm.kreosoft.space/api/account/register"

    func performRegistration(
        with data: RegistrationData,
        completion: @escaping (Result<TokenModel, RegistrationError>) -> Void
    ) {
        let parameters: [String: Any] = [
            "userName": data.userName,
            "name": data.name,
            "password": data.password,
            "email": data.email,
            "birthDate": data.birthDate,
            "gender": data.gender
        ]

        AF.request(
            baseURL,
            method: .post,
            parameters: parameters,
            encoding: JSONEncoding.default
        ).responseData { response in
            self.handleRegistrationResponse(response, completion: completion)
        }
    }

    private func handleRegistrationResponse(
        _ response: AFDataResponse<Data>,
        completion: @escaping (Result<TokenModel, RegistrationError>) -> Void
    ) {
        switch response.result {
        case .success(let data):
            guard let httpResponse = response.response else {
                completion(.failure(.networkError("Нет ответа от сервера")))
                return
            }

            switch httpResponse.statusCode {
            case 200...299:
                do {
                    let token = try JSONDecoder().decode(TokenModel.self, from: data)
                    completion(.success(token))
                } catch {
                    completion(.failure(.networkError("Ошибка декодирования токена")))
                }
            case 400:
                completion(.failure(.serverError(400)))
            default:
                completion(.failure(.serverError(httpResponse.statusCode)))
            }
        case .failure(let error):
            completion(.failure(.networkError(error.localizedDescription)))
        }
    }
}
