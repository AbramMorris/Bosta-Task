//
//  Photo.swift
//  Bosta
//
//  Created by abram on 15/09/2025.
//
//
struct Photo: Codable {
    let albumId: Int
    let id: Int
    let title: String
    let url: String
    let thumbnailUrl: String
    
    var safeThumbnailUrl: String {
        if let hex = thumbnailUrl.split(separator: "/").last {
            return "https://placehold.co/150x150/\(hex)/ffffff.png?text=Hello"
        }
        return "https://placehold.co/150x150.png?text=Hello"
    }
}

