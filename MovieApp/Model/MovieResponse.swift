//
//  MovieResponse.swift
//  MovieApp
//
//  Created by Devang Parmar on 13/04/26.
//

struct MovieResponse: Decodable {
    let page: Int
    let results: [Movie]
}
