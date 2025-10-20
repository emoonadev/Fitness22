//
//  ServerResponse.swift
//  Fitness22
//
//  Created by Mickael Belhassen on 20/10/2025.
//

struct ServerResponse<Model: Codable>: Codable {
    let message: String
    let httpCode: Int
    var data: Model?
}
