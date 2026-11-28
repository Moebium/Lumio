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
        return response.hits
    }
}
