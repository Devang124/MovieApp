//
//  WatchListView.swift
//  MovieApp
//
//  Created by Devang Parmar on 14/04/26.
//

import SwiftUI

struct WatchListView: View {
    
    @StateObject private var manager = WatchListManager.shared
    
    var body: some View {
        ZStack {
            // Root background force
            Color("AppBackground")
                .ignoresSafeArea()
            
            NavigationStack {
                VStack(spacing: 0) {
                    if manager.movies.isEmpty {
                        emptyStateView
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .background(Color("AppBackground"))
                    } else {
                        List {
                            ForEach(manager.movies) { movie in
                                NavigationLink {
                                    MovieDetailView(movie: movie)
                                } label: {
                                    WatchListMovieRow(movie: movie)
                                }
                                .listRowBackground(Color("AppBackground"))
                                .listRowSeparator(.hidden)
                            }
                            .onDelete(perform: deleteItems)
                        }
                        .listStyle(.plain)
                        .scrollContentBackground(.hidden)
                        .background(Color("AppBackground"))
                    }
                }
                .navigationTitle("Watch List")
                .navigationBarTitleDisplayMode(.inline)
                .toolbarBackground(Color("AppBackground"), for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)
            }
        }
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "bookmark.slash")
                .font(.system(size: 80))
                .foregroundColor(Color("SecondaryText"))
            
            VStack(spacing: 8) {
                Text("There is no movie yet!")
                    .font(.title3)
                    .fontWeight(.bold)
                
                Text("Find your movie by Type title, categories, years, etc")
                    .font(.subheadline)
                    .foregroundColor(Color("SecondaryText"))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }
        }
    }

    private func deleteItems(at offsets: IndexSet) {
        offsets.forEach { index in
            let movie = manager.movies[index]
            manager.toggleBookmark(for: movie)
        }
    }
}

struct WatchListMovieRow: View {
    let movie: Movie
    
    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            // Poster
            CachedAsyncImage(urlString: movie.posterURL)
                .frame(width: 95, height: 120)
                .cornerRadius(16)
            
            VStack(alignment: .leading, spacing: 8) {
                Text(movie.title)
                    .font(.headline)
                    .foregroundColor(Color("PrimaryText"))
                    .lineLimit(2)
                
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .foregroundColor(.orange)
                        .font(.caption)
                    Text(movie.displayRating)
                        .font(.subheadline)
                        .foregroundColor(.orange)
                        .fontWeight(.semibold)
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Label(movie.genre, systemImage: "ticket")
                    Label(movie.releaseYear, systemImage: "calendar")
                    Label(movie.duration, systemImage: "clock")
                }
                .font(.caption)
                .foregroundColor(Color("SecondaryText"))
            }
            .padding(.vertical, 4)
            
            Spacer()
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    WatchListView()
}
