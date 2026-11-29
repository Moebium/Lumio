//
//  PhotoService.swift
//  Lumio
//
//  Created by Raihan Aji Kinarya on 29/11/26.
//

import Foundation

struct PhotoService: PhotoServiceProtocol {
    private var apiKey: String {
        Bundle.main.object(forInfoDictionaryKey: "PIXABAY_API_KEY") as? String ?? ""
    }
    
    func fetchPhotos(query: String) async throws -> [Photo] {
        let cacheKey = "photo_\(query)"
        
        if let data = UserDefaults.standard.data(forKey: cacheKey),
           let cached = try? JSONDecoder().decode(CachedPhotos.self, from: data),
           Date().timeIntervalSince(cached.savedAt) < 60 * 60 * 24 {
            return cached.photos
        }
        var components = URLComponents(string: "https://pixabay.com/api/")
        components?.queryItems = [
            URLQueryItem(name: "key", value: apiKey),
            URLQueryItem(name: "q", value: query),
            URLQueryItem(name: "image_type", value: "photo"),
            URLQueryItem(name: "per_page", value: "40")
        ]
        guard let url = components?.url else {
            throw URLError(.badURL)
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let response = try JSONDecoder().decode(PhotoResponse.self, from: data)
        
        let cached = CachedPhotos(photos: response.hits, savedAt: Date())
        if let encoded = try? JSONEncoder().encode(cached) {
            UserDefaults.standard.set(encoded, forKey: cacheKey)
        }
        return response.hits
    }
}
