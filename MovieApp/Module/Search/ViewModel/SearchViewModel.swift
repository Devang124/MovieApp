//
//  SearchViewModel.swift
//  MovieApp
//
//  Created by Devang Parmar on 10/04/26.
//

import Combine

import Foundation

@MainActor
final class SearchViewModel: ObservableObject {

    @Published var movies: [Movie] = []
    @Published var searchText: String = ""
    @Published var isLoading: Bool = false
    
    private let service: MovieServiceProtocol
    private var searchTask: Task<Void, Never>?

    init(service: MovieServiceProtocol = MovieService()) {
        self.service = service
        setupSearch()
    }

    private func setupSearch() {
        Task {
            for await query in $searchText.values {
                searchTask?.cancel()
                
                searchTask = Task {
                    do {
                        // debounce
                        try await Task.sleep(nanoseconds: 500_000_000)
                        
                        guard !Task.isCancelled else { return }
                        await self.searchVisibleMovies(query: query)
                    } catch {
                        // Task cancell
                    }
                }
            }
        }
    }

    func searchVisibleMovies(query: String) async {
        guard !query.isEmpty else {
            self.movies = []
            return
        }

        isLoading = true
        do {
            let response = try await service.searchMovies(query: query, page: 1)
            self.movies = response
        } catch {
            self.movies = []
            print("Search failed: \(error)")
        }
        isLoading = false
    }
}
