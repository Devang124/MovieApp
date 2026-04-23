//
//  CachedAsyncImage.swift
//  MovieApp
//
//  Created by Devang Parmar on 13/04/26.
//

import SwiftUI

struct CachedAsyncImage: View {

    let urlString: String

    @StateObject
    private var loader = ImageLoader()

    var body: some View {

        Group {
            if let image = loader.image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                ProgressView()
            }
        }
        .task {
            await loader.loadImage(from: urlString)
        }
    }
}
