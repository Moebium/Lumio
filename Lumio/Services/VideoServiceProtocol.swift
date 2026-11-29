//
//  VideoServiceProtocol.swift
//  Lumio
//
//  Created by Raihan Aji Kinarya on 29/11/26.
//

import Foundation

protocol VideoServiceProtocol {
    func fetchVideos(query: String) async throws -> [Video]
}
