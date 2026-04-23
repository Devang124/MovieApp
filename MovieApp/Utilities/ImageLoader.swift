//
//  ImageLoader.swift
//  MovieApp
//
//  Created by Devang Parmar on 13/04/26.
//

import SwiftUI
import Combine

@MainActor
final class ImageLoader: ObservableObject {

    @Published var image: UIImage?

    func loadImage(from urlString: String) async {

        if let cachedImage =
            await ImageCache.shared.getImage( forKey: urlString ) {

            self.image = cachedImage
            return
        }

        guard let url = URL(string: urlString) else {
            return
        }

        do {
            let (data, _) =
            try await URLSession.shared.data(from: url)

            if let uiImage =
                UIImage(data: data) {

                await ImageCache.shared.setImage(
                    uiImage,
                    forKey: urlString
                )

                self.image = uiImage
            }

        } catch {

            print("Image loading failed")

        }
    }
}
