//
//  Movie.swift
//  MovieApp
//
//  Created by Devang Parmar on 10/04/26.
//

import Foundation

struct Movie: Identifiable, Codable {

    let id: Int
    let title: String
    let poster_path: String?
    let overview: String?

    let vote_average: Double?
    let release_date: String?

    var displayRating: String {
        guard let vote_average else { return "N/A" }
        return String(format: "%.1f", vote_average)
    }

    var releaseYear: String {
        guard let release_date, let firstFour = release_date.components(separatedBy: "-").first else {
            return "N/A"
        }
        return firstFour
    }

    var genre: String { "Action" }
    var duration: String { "139 minutes" }

    var posterURL: String {

        guard let poster_path else {
            return ""
        }

        return APIConstants.imageBaseURL +
               poster_path
    }
}
