//
//  HomeView.swift
//  MovieApp
//
//  Created by Devang Parmar on 10/04/26.
//

import SwiftUI

struct HomeView: View {

    @StateObject private var viewModel = HomeViewModel()

    var body: some View {
        ZStack {
            Color("AppBackground")
                .ignoresSafeArea()
            
            NavigationStack {
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        headerView
                            .padding(.top, 20)
                        
                        SearchBarView()

                        FeaturedMoviesView(movies: viewModel.featuredMovies)
                        
                        CategoryTabView(selectedCategory: $viewModel.selectedCategory)

                        MovieGridView(movies: viewModel.movies)
                    }
                    .padding(.horizontal)
                    .frame(maxWidth: .infinity, minHeight: 0)
                }
                .scrollContentBackground(.hidden) 
                .background(Color("AppBackground").ignoresSafeArea())
                .navigationBarHidden(true)
            }
        }
        .task {
            await viewModel.fetchMovies()
        }
    }
        
}

extension HomeView {

    var headerView: some View {

        Text("What do you want to watch?")
            .font(.title2)
            .fontWeight(.bold)
            .foregroundColor(Color("PrimaryText"))
    }
}
#Preview {
    HomeView()
}
