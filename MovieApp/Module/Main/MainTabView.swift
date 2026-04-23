//
//  MainTabView.swift
//  MovieApp
//
//  Created by Devang Parmar on 10/04/26.
//

import SwiftUI

struct MainTabView: View {

    var body: some View {

        TabView {

            HomeView()
                .tabItem {
                    Image(systemName: "house")
                    Text("Home")
                }

            Text("Watch List")
                .foregroundColor(.primary)
                .tabItem {
                    Image(systemName: "bookmark")
                    Text("Watch list")
                }

        }
        .accentColor(.blue)
    }
}
