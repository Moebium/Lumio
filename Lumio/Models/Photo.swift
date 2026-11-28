//
//  Photo.swift
//  Lumio
//
//  Created by Raihan Aji Kinarya on 28/11/26.
//

import Foundation

struct Photo: Codable, Identifiable {
    let id: Int
    let tags: String
    let user: String
    let webformatURL: URL
    let largeImageURL: URL
}

struct PhotoResponse: Codable {
    let hits: [Photo]
}
