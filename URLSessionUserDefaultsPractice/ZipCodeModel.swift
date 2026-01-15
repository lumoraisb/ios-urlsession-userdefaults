//
//  CepModel.swift
//  URLSessionUserDefaultsPractice
//
//  Created by Jean Carlos on 15/09/24.
//

import Foundation

struct ZipCodeModel: Codable {
    let zipCode: String
    let publicPlace: String
    let neighborhood: String
    let locality: String
    let ddd: String
    let uf: String
    
    enum CodingKeys: String, CodingKey {
        case zipCode = "cep"
        case publicPlace = "logradouro"
        case neighborhood = "bairro"
        case locality = "localidade"
        case ddd
        case uf
    }
}
