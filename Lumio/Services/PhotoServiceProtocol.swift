//
//  PhotoServiceProtocol.swift
//  Lumio
//
//  Created by Raihan Aji Kinarya on 29/11/26.
//

import Foundation

protocol PhotoServiceProtocol {
    func fetchPhotos(query: String) async throws -> [Photo]
}

