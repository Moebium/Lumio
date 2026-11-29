//
//  VideoFeedViewModel.swift
//  Lumio
//
//  Created by Raihan Aji Kinarya on 29/11/26.
//

import Foundation
import Combine

@MainActor
class VideoFeedViewModel: ObservableObject {
    @Published var videos: [Video] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let service: VideoServiceProtocol
    
    init(service: VideoServiceProtocol? = nil) {
        self.service = service ?? VideoService()
    }
    
    func loadVideos(query: String = "nature") async {
        isLoading = true
        errorMessage = nil
        do {
            videos = try await service.fetchVideos(query: query)
        } catch {
            errorMessage = "Failed to load videos"
        }
        isLoading = false
    }
}
