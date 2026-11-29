//
//  VideoCard.swift
//  Lumio
//
//  Created by Raihan Aji Kinarya on 29/11/26.
//

import SwiftUI
import AVKit

struct VideoCard: View {
    let video: Video
    let isActive: Bool
    
    @State private var player: AVPlayer?
    @State private var isMuted = true
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Color.black
            
            if let player {
                VideoPlayer(player: player)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("By \(video.user)")
                    .font(.headline)
                Text(video.tags)
                    .font(.caption)
            }
            .foregroundStyle(.white)
            .padding()
            .padding(.bottom, 75)
            
            Button {
                isMuted.toggle()
                player?.isMuted = isMuted
            } label: {
                Image(systemName: isMuted ? "speaker.slash.fill" : "speaker.wave.2.fill")
                    .font(.title2)
                    .foregroundStyle(.white)
                    .padding()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
            .padding(.bottom, 75)
        }
        .onAppear {
            guard player == nil, let url = URL(string: video.videos.medium.url) else {
                return
            }
            let newPlayer = AVPlayer(url: url)
            newPlayer.isMuted = true
            if isActive { newPlayer.play() }
            player = newPlayer
        }
        .onChange(of: isActive) { _, active in
            if active {
                player?.play()
            } else {
                player?.pause()
            }
        }
    }
}
