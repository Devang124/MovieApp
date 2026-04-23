//
//  APIClient.swift
//  MovieApp
//
//  Created by Devang Parmar on 10/04/26.
//

import Foundation

final class APIClient {

    static let shared = APIClient()

    private init() {}

    func request<T: Decodable>( endPoint: MovieEndpoint, responseType: T.Type) async throws -> T {

        guard let url = endPoint.url else {
            throw NetworkError.custom("Invalid URL")
        }

        let (data, response) = try await URLSession.shared.data( from: url )

        guard let httpResponse = response as? HTTPURLResponse,
              200...299 ~= httpResponse.statusCode
        else {
            throw NetworkError.custom( "invalid response" )
        }

        do {
            return try JSONDecoder().decode( T.self, from: data )
        } catch {
            throw NetworkError.decodingError
        }
    }
}
