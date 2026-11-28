//
//  PhotoGridViewModel.swift
//  Lumio
//
//  Created by Raihan Aji Kinarya on 29/11/26.
//

import Foundation
import Combine

@MainActor
class PhotoGridViewModel: ObservableObject {
    @Published var photos: [Photo] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let service: PhotoServiceProtocol
    
    init(service: PhotoServiceProtocol? = nil) {
        self.service = service ?? PhotoService()
    }
    
    func loadPhotos(query: String = "nature") async {
        isLoading = true
        errorMessage = nil
        do {
            photos = try await service.fetchPhotos(query: query)
        } catch {
            errorMessage = "Failed to load photos"
        }
        isLoading = false
    }
}
