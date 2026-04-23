//
//  HomeViewModel.swift
//  MovieApp
//
//  Created by Devang Parmar on 10/04/26.
//

import Foundation
import Combine

enum MovieCategory: String, CaseIterable {
    case nowPlaying = "Now playing"
    case upcoming = "Upcoming"
    case topRated = "Top rated"
    case popular = "Popular"

    var endpoint: MovieEndpoint {
        switch self {
        case .nowPlaying: return .nowPlaying(page: 1)
        case .upcoming: return .upcoming(page: 1)
        case .topRated: return .topRated(page: 1)
        case .popular: return .popular(page: 1)
        }
    }
}

@MainActor
final class HomeViewModel: ObservableObject {

    @Published var movies: [Movie] = []
    @Published var featuredMovies: [Movie] = []
    @Published var selectedCategory: MovieCategory = .nowPlaying

    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let service: MovieServiceProtocol
    private var cancellables = Set<AnyCancellable>()

    private enum FetchItem {
        case category([Movie])
        case featured([Movie])
    }

    init(service: MovieServiceProtocol = MovieService()) {
        self.service = service
        setupBindings()
    }
    
    private func setupBindings() {
        $selectedCategory
            .dropFirst()
            .sink { [weak self] _ in
                Task {
                    await self?.fetchMovies()
                }
            }
            .store(in: &cancellables)
    }

    func fetchMovies() async {
        isLoading = true
        errorMessage = nil
        
        do {
            try await withThrowingTaskGroup(of: FetchItem.self) { group in
                group.addTask {
                    let movies = try await self.service.fetchMovies(endPoint: self.selectedCategory.endpoint)
                    return .category(movies)
                }
                
                if self.featuredMovies.isEmpty {
                    group.addTask {
                        let movies = try await self.service.fetchMovies(endPoint: .popular(page: 1))
                        return .featured(movies)
                    }
                }
                
                for try await result in group {
                    switch result {
                    case .category(let fetchedMovies):
                        self.movies = fetchedMovies
                    case .featured(let fetchedMovies):
                        self.featuredMovies = fetchedMovies
                    }
                }
            }
        } catch {
            errorMessage = "Failed to load movies: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
}
