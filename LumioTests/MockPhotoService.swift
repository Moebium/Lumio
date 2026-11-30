//
//  MockPhotoService.swift
//  LumioTests
//
//  Created by Raihan Aji Kinarya on 30/11/26.
//

import Foundation
@testable import Lumio

struct MockPhotoService: PhotoServiceProtocol {
    var photos: [Photo] = []
    var shouldFail = false
    
    func fetchPhotos(query: String) async throws -> [Photo] {
        if shouldFail {
            throw URLError(.notConnectedToInternet)
        }
        return photos
    }
}
