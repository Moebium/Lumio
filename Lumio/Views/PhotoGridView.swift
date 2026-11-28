//
//  PhotoGridView.swift
//  Lumio
//
//  Created by Raihan Aji Kinarya on 29/11/26.
//

import SwiftUI

struct PhotoGridView: View {
    @StateObject private var viewModel = PhotoGridViewModel()
    
    var body: some View {
        Text("Photos: \(viewModel.photos.count)")
            .task {
                await viewModel.loadPhotos()
            }
    }
}
