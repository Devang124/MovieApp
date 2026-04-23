//
//  FeaturedMoviesView.swift
//  MovieApp
//
//  Created by Devang Parmar on 10/04/26.
//
import SwiftUI

struct FeaturedMoviesView: View {

    let movies: [Movie]

    var body: some View {

        ScrollView( .horizontal, showsIndicators: false ) {

            HStack(spacing: 30) {
                ForEach(Array(movies.enumerated()), id: \.element.id) { index, movie in
                    NavigationLink {
                        MovieDetailView(movie: movie)
                    } label: {
                        FeaturedMovieCard(movie: movie, index: index + 1)
                    }
                }
            }
//            .padding(.leading, 10)
        }
    }
}

struct FeaturedMovieCard: View {

    let movie: Movie
    let index: Int

    var body: some View {
        
        ZStack(alignment: .bottomLeading) {

            CachedAsyncImage(urlString: movie.posterURL)
                .frame(width: 150, height: 210)
                .cornerRadius(16)
                .padding(.leading, 30) 
            
            Text("\(index)")
                .font(.system(size: 120, weight: .black))
                .foregroundColor(Color("AppBackground"))
                .shadow(color: .blue, radius: 1)
                .shadow(color: .blue, radius: 1)
                .shadow(color: .blue, radius: 1)
                .offset(x: 0, y: 40)

        }
        .frame(width: 180, height: 250)
    }
}
