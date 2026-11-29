//
//  VideoService.swift
//  Lumio
//
//  Created by Raihan Aji Kinarya on 29/11/26.
//

import Foundation

struct VideoService: VideoServiceProtocol {
    private var apiKey: String {
        Bundle.main.object(forInfoDictionaryKey: "PIXABAY_API_KEY") as? String ?? ""
    }
    
    func fetchVideos(query: String) async throws -> [Video] {
        let cacheKey = "viedeos_\(query)"
        
        if let data = UserDefaults.standard.data(forKey: cacheKey),
           let cached = try? JSONDecoder().decode(CachedVideos.self, from: data),
           Date().timeIntervalSince(cached.savedAt) < 60 * 60 * 24 {
            return cached.videos
        }
        
        var components = URLComponents(string: "https://pixabay.com/api/videos/")
        components?.queryItems = [
            URLQueryItem(name: "key", value: apiKey),
            URLQueryItem(name: "q", value: query),
            URLQueryItem(name: "per_page", value: "20")
        ]
        guard let url = components?.url else {
            throw URLError(.badURL)
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let response = try JSONDecoder().decode(VideoResponse.self, from: data)
        
        let cached = CachedVideos(videos: response.hits, savedAt: Date())
        if let encoded = try? JSONEncoder().encode(cached) {
            UserDefaults.standard.set(encoded,forKey: cacheKey)
        }
        return response.hits
    }
}
