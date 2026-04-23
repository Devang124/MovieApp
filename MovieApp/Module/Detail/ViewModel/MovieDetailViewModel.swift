//
//  MovieDetailViewModel.swift
//  MovieApp
//
//  Created by Devang Parmar on 10/04/26.
//

import Combine
import Foundation

@MainActor
class MovieDetailViewModel: ObservableObject {
    
    @Published var movie: Movie?
    @Published var cast: [CastMember] = []
    @Published var reviews: [Review] = []
    @Published var similarMovies: [Movie] = []
    
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let service: MovieServiceProtocol
    private let movieId: Int
    
    init(movieId: Int, service: MovieServiceProtocol = MovieService()) {
        self.movieId = movieId
        self.service = service
    }
    
    private enum DetailFetchItem {
        case movie(Movie)
        case cast([CastMember])
        case reviews([Review])
        case similar([Movie])
    }
    
    func fetchAllDetails() async {
        isLoading = true
        errorMessage = nil
        
        do {
            try await withThrowingTaskGroup(of: DetailFetchItem.self) { group in
                
                group.addTask {
                    let movie = try await self.service.fetchMovieDetail(id: self.movieId)
                    return .movie(movie)
                }
                
                group.addTask {
                    let cast = try await self.service.fetchCredits(id: self.movieId)
                    return .cast(cast)
                }
                
                group.addTask {
                    let reviews = try await self.service.fetchReviews(id: self.movieId)
                    return .reviews(reviews)
                }
                
                group.addTask {
                    let similar = try await self.service.fetchSimilar(id: self.movieId)
                    return .similar(similar)
                }
                
                for try await result in group {
                    switch result {
                    case .movie(let fetchedMovie):
                        self.movie = fetchedMovie
                    case .cast(let fetchedCast):
                        self.cast = fetchedCast
                    case .reviews(let fetchedReviews):
                        self.reviews = fetchedReviews
                    case .similar(let fetchedSimilar):
                        self.similarMovies = fetchedSimilar
                    }
                }
            }
        } catch {
            errorMessage = "Failed to load movie details: \(error.localizedDescription)"
        }

        isLoading = false
    }
}
