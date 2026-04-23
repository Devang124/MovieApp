//
//  ImageCache.swift
//  MovieApp
//
//  Created by Devang Parmar on 13/04/26.
//

import UIKit
import CryptoKit

actor ImageCache {

    static let shared = ImageCache()

    private init() {
        createCacheDirectory()
    }

    private let memoryCache = NSCache<NSString, UIImage>()
    private let fileManager = FileManager.default
    
    private var cacheDirectory: URL? {
        fileManager.urls(for: .cachesDirectory, in: .userDomainMask).first?.appendingPathComponent("ImageCache")
    }

    private func createCacheDirectory() {
        guard let url = cacheDirectory else { return }
        if !fileManager.fileExists(atPath: url.path) {
            try? fileManager.createDirectory(at: url, withIntermediateDirectories: true)
        }
    }

    func getImage(forKey key: String) -> UIImage? {

        if let image = memoryCache.object(forKey: key as NSString) {
            return image
        }

        guard let fileURL = filePath(for: key),
              let data = try? Data(contentsOf: fileURL),
              let image = UIImage(data: data) else {
            return nil
        }
        print("\(fileURL)")
        memoryCache.setObject(image, forKey: key as NSString)
        return image
    }

    func setImage(_ image: UIImage, forKey key: String) {
        memoryCache.setObject(image, forKey: key as NSString)

        Task(priority: .background) {
            guard let fileURL = filePath(for: key),
                  let data = image.jpegData(compressionQuality: 0.8) else {
                return
            }
            try? data.write(to: fileURL)
        }
    }

    private func filePath(for key: String) -> URL? {
        let fileName = sha256(key)
        return cacheDirectory?.appendingPathComponent(fileName)
    }

    private func sha256(_ string: String) -> String {
        let data = Data(string.utf8)
        let hash = SHA256.hash(data: data)
        return hash.compactMap { String(format: "%02x", $0) }.joined()
    }
}
