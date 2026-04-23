//
//  SearchBarView.swift
//  MovieApp
//
//  Created by Devang Parmar on 10/04/26.
//

import SwiftUI

struct SearchBarView: View {

    @State private var searchText = ""

    var body: some View {

        HStack {
            TextField("Search", text: $searchText)
                .foregroundColor(Color("PrimaryText"))
                .onSubmit {
                    NotificationCenter.default.post(
                        name: Notification.Name("SwitchToSearch"),
                        object: searchText
                    )
                }
            
            Image(systemName: "magnifyingglass")
                .foregroundColor(Color("SecondaryText"))
        }
        .padding()
        .background(Color("SearchBarBackground"))
        .cornerRadius(16)
        .foregroundColor(Color("PrimaryText"))
    }
}
