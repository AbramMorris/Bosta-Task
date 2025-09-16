//
//  User.swift
//  Bosta
//
//  Created by abram on 15/09/2025.
//
struct User: Codable {
    let id: Int
    let name: String
    let address: Address?

    struct Address: Codable {
        let street: String?
        let city: String?

        var full: String {
            [street, city].compactMap { $0 }.joined(separator: ", ")
        }
    }
}

