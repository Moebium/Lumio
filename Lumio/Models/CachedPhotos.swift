//
//  ChachedPhotos.swift
//  Lumio
//
//  Created by Raihan Aji Kinarya on 29/11/26.
//

import Foundation

struct CachedPhotos: Codable {
    let photos: [Photo]
    let savedAt: Date
}
