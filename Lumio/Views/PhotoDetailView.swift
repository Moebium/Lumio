//
//  PhotoDetailView.swift
//  Lumio
//
//  Created by Raihan Aji Kinarya on 29/11/26.
//

import SwiftUI

struct PhotoDetailView: View {
    let photo: Photo
    @EnvironmentObject private var favorites: FavoritesStore
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                AsyncImage(url: photo.largeImageURL) { phase in
                    switch phase{
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFit()
                    case .failure:
                        Image(systemName: "photo")
                            .foregroundStyle(.secondary)
                    default:
                        ProgressView()
                    }
                }
                Text("By \(photo.user)")
                    .font(.headline)
                Text(photo.tags)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
        .navigationTitle("Photo")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    favorites.toggle(photo)
                } label: {
                    Image(systemName: favorites.isFavorite(photo) ? "heart.fill" : "heart")
                        .foregroundStyle(favorites.isFavorite(photo) ? Color.red : Color.primary)
                }
            }
        }
    }
}
