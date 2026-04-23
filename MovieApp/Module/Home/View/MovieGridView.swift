//
//  MovieGridView.swift
//  MovieApp
//
//  Created by Devang Parmar on 10/04/26.
//

import SwiftUI

struct MovieGridView: View {

    let movies: [Movie]

    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {

        LazyVGrid( columns: columns, spacing: 16 ) {

            ForEach(movies) { movie in

                NavigationLink {

                    MovieDetailView(movie: movie)

                } label: {

                    MovieGridItemView(movie: movie)

                }
            }
        }
    }
}

struct MovieGridItemView: View {

    let movie: Movie

    var body: some View {

        CachedAsyncImage(urlString: movie.posterURL)
            .frame(height: 145)
            .cornerRadius(16)
    }
}
