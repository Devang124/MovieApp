//
//  MovieService.swift
//  MovieApp
//
//  Created by Devang Parmar on 10/04/26.
//

import Foundation

protocol MovieServiceProtocol {
    func fetchMovies(endPoint: MovieEndpoint) async throws -> [Movie]
    func searchMovies(query: String, page: Int) async throws -> [Movie]
    func fetchMovieDetail(id: Int) async throws -> Movie
    func fetchCredits(id: Int) async throws -> [CastMember]
    func fetchReviews(id: Int) async throws -> [Review]
    func fetchSimilar(id: Int) async throws -> [Movie]
}

final class MovieService: MovieServiceProtocol {

    private let apiClient = APIClient.shared

    func fetchMovies(endPoint: MovieEndpoint) async throws -> [Movie] {
        let response: MovieResponse = try await apiClient.request(
            endPoint: endPoint,
            responseType: MovieResponse.self
        )
        return response.results
    }

    func searchMovies(query: String, page: Int = 1) async throws -> [Movie] {
        let response: MovieResponse = try await apiClient.request(
            endPoint: .search(query: query, page: page),
            responseType: MovieResponse.self
        )
        return response.results
    }

    func fetchMovieDetail(id: Int) async throws -> Movie {
        return try await apiClient.request(
            endPoint: .detail(id: id),
            responseType: Movie.self
        )
    }

    func fetchCredits(id: Int) async throws -> [CastMember] {
        let response: CastResponse = try await apiClient.request(
            endPoint: .credits(id: id),
            responseType: CastResponse.self
        )
        return response.cast
    }

    func fetchReviews(id: Int) async throws -> [Review] {
        let response: ReviewResponse = try await apiClient.request(
            endPoint: .reviews(id: id),
            responseType: ReviewResponse.self
        )
        return response.results
    }

    func fetchSimilar(id: Int) async throws -> [Movie] {
        let response: MovieResponse = try await apiClient.request(
            endPoint: .similar(id: id),
            responseType: MovieResponse.self
        )
        return response.results
    }
}
