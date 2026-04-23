//
//  DetailModel.swift
//  MovieApp
//

import Foundation

struct CastResponse: Codable {
    let id: Int
    let cast: [CastMember]
}

struct CastMember: Identifiable, Codable {
    let id: Int
    let name: String
    let character: String?
    let profile_path: String?
}

struct ReviewResponse: Codable {
    let id: Int
    let results: [Review]
}

struct Review: Identifiable, Codable {
    let id: String
    let author: String
    let content: String
}
