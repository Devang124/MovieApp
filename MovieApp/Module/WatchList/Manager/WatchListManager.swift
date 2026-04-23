//
//  WatchListManager.swift
//  MovieApp
//
//  Created by Devang Parmar on 14/04/26.
//

import Foundation
import Combine

@MainActor
class WatchListManager: ObservableObject {
    
    static let shared = WatchListManager()
    
    @Published private(set) var movies: [Movie] = []
    
    private let key = "watch_list_movies"
    
    private init() {
        loadResponse()
    }
    
    func toggleBookmark(for movie: Movie) {
        if isBookmarked(movie) {
            remove(movie)
        } else {
            add(movie)
        }
    }
    
    func isBookmarked(_ movie: Movie) -> Bool {
        movies.contains(where: { $0.id == movie.id })
    }
    
    private func add(_ movie: Movie) {
        movies.append(movie)
        saveResponse()
    }
    
    private func remove(_ movie: Movie) {
        movies.removeAll(where: { $0.id == movie.id })
        saveResponse()
    }
    
    private func saveResponse() {
        if let encoded = try? JSONEncoder().encode(movies) {
            UserDefaults.standard.set(encoded, forKey: key)
        }
    }
    
    private func loadResponse() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([Movie].self, from: data) {
            movies = decoded
        }
    }
}
