//
//  VideoFeedView.swift
//  Lumio
//
//  Created by Raihan Aji Kinarya on 29/11/26.
//

import SwiftUI

struct VideoFeedView: View {
    @StateObject private var viewModel = VideoFeedViewModel()
    @State private var activeID: Int?
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 0) {
                ForEach(viewModel.videos) { video in
                    VideoCard(video: video, isActive: activeID == video.id)
                        .containerRelativeFrame([.horizontal, .vertical])
                }
            }
            .scrollTargetLayout()
        }
        .scrollTargetBehavior(.paging)
        .scrollPosition(id: $activeID)
        .backgroundStyle(Color.black)
        .ignoresSafeArea()
        .overlay {
            if viewModel.isLoading && viewModel.videos.isEmpty {
                ProgressView()
                    .tint(.white)
            } else if let message = viewModel.errorMessage {
                Text(message)
                    .foregroundStyle(.white)
            }
        }
        .overlay(alignment: .top) {
            Link("Videos provided by Pixabay", destination: URL(string: "https://pixabay.com")!)
                .font(.caption)
                .foregroundStyle(.white.opacity(0.7))
                .padding(.top, 60)
        }
        .task {
            await viewModel.loadVideos()
            activeID = viewModel.videos.first?.id
        }
    }
}
