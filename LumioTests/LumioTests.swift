//
//  LumioTests.swift
//  LumioTests
//
//  Created by Raihan Aji Kinarya on 30/11/26.
//

import XCTest
@testable import Lumio

@MainActor
final class PhotoGridViewModelTest: XCTestCase {
    
    func testLoadPhotosSuccess() async {
        let photo = Photo(
            id: 1,
            tags: "nature",
            user: "tester",
            webformatURL: URL(string: "https://example.com/a.jpg")!,
            largeImageURL: URL(string: "https://example.com/b.jpg")!
        )
        let viewModel = PhotoGridViewModel(service: MockPhotoService(photos: [photo]))
        
        await viewModel.loadPhotos()
        
        XCTAssertEqual(viewModel.photos.count, 1)
        XCTAssertNil(viewModel.errorMessage)
    }
    
    func testLoadPhotosFailure() async {
        let viewModel = PhotoGridViewModel(service: MockPhotoService(shouldFail: true))
        
        await viewModel.loadPhotos()
        
        XCTAssertTrue(viewModel.photos.isEmpty)
        XCTAssertEqual(viewModel.errorMessage, "Failed to load photos")
    }
}
