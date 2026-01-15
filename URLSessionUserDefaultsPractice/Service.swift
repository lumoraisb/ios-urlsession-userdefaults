//
//  Service.swift
//  URLSessionUserDefaultsPractice
//
//  Created by Jean Carlos on 15/09/24.
//

import Foundation

enum ServiceError: Error {
    case invalidURL
    case decodeFailure(Error)
    case networkError(Error?)
}

class Service {
    
    let baseURL = "https://viacep.com.br/ws"
    
    func searchZipCode(_ zipCode: String, completion: @escaping (Result<ZipCodeModel, ServiceError>) -> Void)  {
        let path = "/\(zipCode)/json"
        
        guard let url = URL(string: baseURL + path) else { return }
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data else {
                completion(.failure(.networkError(error)))
                return
            }
            
            do {
                let address = try JSONDecoder().decode(ZipCodeModel.self, from: data)
                completion(.success(address))
            } catch {
                completion(.failure(.decodeFailure(error)))
            }
        }
        task.resume()
    }
}
