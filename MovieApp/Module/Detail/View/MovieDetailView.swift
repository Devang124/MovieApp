//
//  MovieDetailView.swift
//  MovieApp
//
//  Created by Devang Parmar on 10/04/26.
//

import Foundation
import SwiftUI

struct MovieDetailView: View {
    let movie: Movie
    @State private var selectedTab = "About Movie"
    @ObservedObject private var watchList = WatchListManager.shared
    @Environment(\.dismiss) var dismiss

    let tabs = ["About Movie", "Reviews", "Cast"]

    var body: some View {
        ZStack {
            Color("AppBackground")
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                            .foregroundColor(Color("PrimaryText"))
                    }
                    
                    Spacer()
                    
                    Text("Detail")
                        .font(.headline)
                        .foregroundColor(Color("PrimaryText"))

                    Spacer()

                    Button {
                        watchList.toggleBookmark(for: movie)
                    } label: {
                        Image(systemName: watchList.isBookmarked(movie) ? "bookmark.fill" : "bookmark")
                            .foregroundColor(watchList.isBookmarked(movie) ? .blue : Color("PrimaryText"))
                    }
                }
                .padding()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 0) {
                        
                        ZStack(alignment: .bottomTrailing) {
                            CachedAsyncImage(urlString: movie.posterURL)
                                .frame(height: 220)
                                .clipShape(
                                    RoundedRectangle(cornerRadius: 16)
                                )
                            
                            ratingBadge
                                .padding(12)
                        }
                        .padding(.horizontal)
                        
                        
                        HStack(alignment: .bottom, spacing: 16) {
                            
                            CachedAsyncImage(urlString: movie.posterURL)
                                .frame(width: 95, height: 120)
                                .cornerRadius(16)
                                .shadow(radius: 10)
                            
                            
                            Text(movie.title)
                                .font(.title3)
                                .fontWeight(.bold)
                                .lineLimit(2)
                                .padding(.bottom, 8)
                        }
                        .padding(.horizontal, 24)
                        .offset(y: -50)
                        .padding(.bottom, -40)
                        
                        HStack(spacing: 12) {
                            HStack(spacing: 4) {
                                Image(systemName: "calendar")
                                Text(movie.releaseYear)
                            }
                            
                            Text("|")
                                .foregroundColor(.secondary)
                            
                            HStack(spacing: 4) {
                                Image(systemName: "clock")
                                Text(movie.duration)
                            }
                            
                            Text("|")
                                .foregroundColor(.secondary)
                            
                            HStack(spacing: 4) {
                                Image(systemName: "ticket")
                                Text(movie.genre)
                            }
                        }
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .frame(maxWidth: .infinity)
                        .padding(.top, 10)
                        .padding(.bottom, 30)
                        
                        HStack(spacing: 30) {
                            ForEach(tabs, id: \.self) { tab in
                                VStack(spacing: 8) {
                                    Text(tab)
                                        .font(.system(size: 16, weight: selectedTab == tab ? .semibold : .regular))
                                        .foregroundColor(selectedTab == tab ? Color("PrimaryText") : Color("SecondaryText"))
                                    
                                    ZStack {
                                        if selectedTab == tab {
                                            Rectangle()
                                                .fill(Color.blue)
                                                .frame(height: 4)
                                                .cornerRadius(2)
                                        } else {
                                            Rectangle()
                                                .fill(Color.clear)
                                                .frame(height: 4)
                                        }
                                    }
                                }
                                .onTapGesture {
                                    selectedTab = tab
                                }
                            }
                        }
                        .padding(.horizontal, 24)
                        
                        VStack(alignment: .leading, spacing: 16) {
                            if selectedTab == "About Movie" {
                                Text(movie.overview ?? "No overview available.")
                                    .font(.body)
                                    .foregroundColor(Color("SecondaryText"))
                                    .lineSpacing(6)
                                    .padding(.top, 20)
                            } else {
                                Text("\(selectedTab) content coming soon...")
                                    .foregroundColor(Color("SecondaryText"))
                                    .padding(.top, 20)
                            }
                        }
                        .padding(.horizontal, 24)
                    }
                }
            }
        }
        .navigationBarHidden(true)
    }
    
    private var ratingBadge: some View {
        HStack(spacing: 4) {
            Image(systemName: "star")
                .foregroundColor(.orange)
            Text(movie.displayRating)
                .foregroundColor(.orange)
                .fontWeight(.semibold)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(Color("CardBackground").opacity(0.8))
        .cornerRadius(8)
    }
}
