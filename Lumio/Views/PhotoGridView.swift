//
//  PhotoGridView.swift
//  Lumio
//
//  Created by Raihan Aji Kinarya on 29/11/26.
//

import SwiftUI

struct PhotoGridView: View {
    @StateObject private var viewModel = PhotoGridViewModel()
    
    private let columns = [
        GridItem(.flexible(), spacing: 2),
        GridItem(.flexible(), spacing: 2),
        GridItem(.flexible(), spacing: 2)
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 2) {
                    ForEach(viewModel.photos) { photo in
                        NavigationLink {
                            PhotoDetailView(photo: photo)
                        } label: {
                            Color.clear
                                .aspectRatio(1, contentMode: .fit)
                                .overlay {
                                    AsyncImage(url: photo.webformatURL) { phase in
                                        switch phase {
                                        case .success(let image):
                                            image
                                                .resizable()
                                                .scaledToFill()
                                        case .failure:
                                            Image(systemName: "photo")
                                                .foregroundStyle(.secondary)
                                        default:
                                            Color.gray.opacity(0.2)
                                        }
                                    }
                                }
                                .clipped()
                        }
                        .buttonStyle(.plain)
                    }
                }
                Link("Photos provided by Pixabay", destination: URL(string: "https://pixabay.com")!)
                    .font(.footnote)
                    .padding()
            }
            .navigationTitle("Lumio")
            .overlay {
                if viewModel.isLoading && viewModel.photos.isEmpty {
                    ProgressView()
                } else if let message = viewModel.errorMessage {
                    Text(message)
                }
            }
            .task {
                await viewModel.loadPhotos()
            }
        }
    }
}
