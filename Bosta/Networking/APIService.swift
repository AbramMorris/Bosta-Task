//
//  APIService.swift
//  Bosta
//
//  Created by abram on 15/09/2025.
//
import Moya
import Foundation

enum APIService {
    case users
    case albums(userId: Int)
    case photos(albumId: Int)
}

extension APIService: TargetType {
    var baseURL: URL { URL(string: Constants.baseURL)! }

    var path: String {
        switch self {
        case .users: return "/users"
        case .albums: return "/albums"
        case .photos: return "/photos"
        }
    }

    var method: Moya.Method { .get }
    var sampleData: Data { Data() }

    var task: Task {
        switch self {
        case .albums(let userId):
            return .requestParameters(parameters: ["userId": userId], encoding: URLEncoding.default)
        case .photos(let albumId):
            return .requestParameters(parameters: ["albumId": albumId], encoding: URLEncoding.default)
        default:
            return .requestPlain
        }
    }

    var headers: [String : String]? { ["Content-Type": "application/json"] }
}

