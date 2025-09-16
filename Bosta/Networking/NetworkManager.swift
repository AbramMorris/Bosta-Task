//
//  NetworkManager.swift
//  Bosta
//
//  Created by abram on 15/09/2025.
//
import Combine
import Moya
import Foundation

final class NetworkManager {
    static let shared = NetworkManager()
    private let provider = MoyaProvider<APIService>()

    private init() {}

    func request<T: Decodable>(_ target: APIService) -> AnyPublisher<T, Error> {
        Future<T, Error> { [weak self] promise in
            guard let self = self else { return }
            self.provider.request(target) { result in
                switch result {
                case .success(let response):
                    do {
                        let data = try response.filterSuccessfulStatusCodes().data
                        let decoded = try JSONDecoder().decode(T.self, from: data)
                        promise(.success(decoded))
                    } catch {
                        promise(.failure(error))
                    }
                case .failure(let error):
                    promise(.failure(error))
                }
            }
        }
        .eraseToAnyPublisher()
    }

    func fetchUsers() -> AnyPublisher<[User], Error> { request(.users) }
    func fetchAlbums(userId: Int) -> AnyPublisher<[Album], Error> { request(.albums(userId: userId)) }
    func fetchPhotos(albumId: Int) -> AnyPublisher<[Photo], Error> { request(.photos(albumId: albumId)) }
}

