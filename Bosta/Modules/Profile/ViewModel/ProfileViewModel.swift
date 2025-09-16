//
//  ProfileViewModel.swift
//  Bosta
//
//  Created by abram on 16/09/2025.
//
import Foundation
import Combine

final class ProfileViewModel {
    @Published private(set) var user: User?
    @Published private(set) var albums: [Album] = []

    private var cancellables = Set<AnyCancellable>()

    func loadData() {
        NetworkManager.shared.fetchUsers()
            .flatMap { users -> AnyPublisher<[Album], Error> in
                guard let chosen = users.first else {
                    return Just([]).setFailureType(to: Error.self).eraseToAnyPublisher()
                }
                self.user = chosen
                return NetworkManager.shared.fetchAlbums(userId: chosen.id)
            }
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: { _ in }, receiveValue: { albums in
                self.albums = albums
            })
            .store(in: &cancellables)
    }
}

