//
//  MovieEndpoint.swift
//  MovieApp
//
//  Created by Devang Parmar on 10/04/26.
//

import Foundation
enum MovieEndpoint {

    case popular(page: Int)
    case nowPlaying(page: Int)
    case upcoming(page: Int)
    case topRated(page: Int)
    case search(query: String, page: Int)
    case detail(id: Int)
    case credits(id: Int)
    case reviews(id: Int)
    case similar(id: Int)

    var path: String {

        switch self {

        case .popular:
            return "/movie/popular"
            
        case .nowPlaying:
            return "/movie/now_playing"
            
        case .upcoming:
            return "/movie/upcoming"
            
        case .topRated:
            return "/movie/top_rated"

        case .search:
            return "/search/movie"
            
        case .detail(let id):
            return "/movie/\(id)"
            
        case .credits(let id):
            return "/movie/\(id)/credits"
            
        case .reviews(let id):
            return "/movie/\(id)/reviews"
            
        case .similar(let id):
            return "/movie/\(id)/similar"
        }
    }

    var queryItems: [URLQueryItem] {

        switch self {

        case .popular(let page), .nowPlaying(let page), .upcoming(let page), .topRated(let page):

            return [
                URLQueryItem(
                    name: "api_key",
                    value: APIConstants.apiKey
                ),
                URLQueryItem(
                    name: "page",
                    value: "\(page)"
                )
            ]

        case .search(let query, let page):

            return [

                URLQueryItem(
                    name: "api_key",
                    value: APIConstants.apiKey
                ),

                URLQueryItem(
                    name: "query",
                    value: query
                ),

                URLQueryItem(
                    name: "page",
                    value: "\(page)"
                )
            ]
            
        case .detail, .credits, .reviews, .similar:
            return [
                URLQueryItem(
                    name: "api_key",
                    value: APIConstants.apiKey
                )
            ]
        }
    }

    var url: URL? {

        var components =
        URLComponents(
            string:
            APIConstants.baseURL + path
        )

        components?.queryItems =
        queryItems

        return components?.url
    }
}
