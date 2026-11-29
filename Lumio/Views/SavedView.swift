//
//  SavedView.swift
//  Lumio
//
//  Created by Raihan Aji Kinarya on 29/11/26.
//

import SwiftUI

struct SavedView: View {
    @EnvironmentObject private var favorites: FavoritesStore
    
    private let columns = [
        GridItem(.flexible(), spacing: 2),
        GridItem(.flexible(), spacing: 2),
        GridItem(.flexible(), spacing: 2)
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 2) {
                    ForEach(favorites.photos) { photo in
                        NavigationLink {
                            PhotoDetailView(photo: photo)
                        } label: {
                            PhotoTile(photo: photo)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .navigationTitle("Saved")
            .overlay {
                if favorites.photos.isEmpty {
                    Text("No saved photos yet")
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}
