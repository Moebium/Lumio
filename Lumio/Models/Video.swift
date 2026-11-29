//
//  Video.swift
//  Lumio
//
//  Created by Raihan Aji Kinarya on 29/11/26.
//

import Foundation

struct Video: Codable, Identifiable {
    let id: Int
    let tags: String
    let user: String
    let duration: Int
    let videos: VideoSizes
}

struct VideoSizes: Codable {
    let medium: VideoFile
    let tiny: VideoFile
}

struct VideoFile: Codable {
    let url: String
    let thumbnail: String
}

struct VideoResponse: Codable {
    let hits: [Video]
}
