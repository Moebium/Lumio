//
//  FavoritesStore.swift
//  Lumio
//
//  Created by Raihan Aji Kinarya on 29/11/26.
//

import Foundation
import Combine

@MainActor
class FavoritesStore: ObservableObject {
    @Published private(set) var photos: [Photo] = []
    
    private let key = "favoritePhotos"
    
    init() {
        load()
    }
    
    func isFavorite(_ photo: Photo) -> Bool {
        photos.contains { $0.id == photo.id}
    }
    
    func toggle(_ photo: Photo) {
        if let index = photos.firstIndex(where: { $0.id == photo.id }) {
            photos.remove(at: index)
        } else {
            photos.insert(photo, at: 0)
        }
        save()
    }
    
    private func save() {
        if let data = try? JSONEncoder().encode(photos) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    
    private func load() {
        guard let data = UserDefaults.standard.data(forKey: key),
              let saved = try? JSONDecoder().decode([Photo].self, from: data) else {
            return
        }
        photos = saved
    }
}
