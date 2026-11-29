//
//  CachedVideos.swift
//  Lumio
//
//  Created by Raihan Aji Kinarya on 29/11/26.
//

import Foundation

struct CachedVideos: Codable {
    let videos: [Video]
    let savedAt: Date
}
