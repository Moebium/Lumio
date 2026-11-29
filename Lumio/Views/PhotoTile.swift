//
//  PhotoTitle.swift
//  Lumio
//
//  Created by Raihan Aji Kinarya on 29/11/26.
//

import SwiftUI

struct PhotoTile: View {
    let photo: Photo
    
    var body: some View {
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
}
