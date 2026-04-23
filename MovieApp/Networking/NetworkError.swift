//
//  NetworkError.swift
//  MovieApp
//
//  Created by Devang Parmar on 10/04/26.
//

import Foundation

public enum NetworkError: LocalizedError {
    case noData
    case decodingError
    case custom(String)
}
