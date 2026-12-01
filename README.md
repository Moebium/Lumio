# Lumio

A SwiftUI photo and video feed app for iOS, powered by the Pixabay API.

## Screenshots

<p align="center">
  <img src="screenshots/photos.png" width="200" alt="Photo grid">
  <img src="screenshots/detail.png" width="200" alt="Photo detail">
  <img src="screenshots/saved.png" width="200" alt="Saved favorites">
  <img src="screenshots/videos.png" width="200" alt="Video feed">
</p>

## Features

- Photo grid with square tiles, loaded from the Pixabay API
- Photo detail screen with author and tags
- Like photos and save them to a local favorites list (persisted with UserDefaults)
- Vertical-swipe video feed that plays one video at a time, with a mute toggle
- Loading and error states, plus a placeholder icon when a single photo fails to load
- Results cached on the device for 24 hours (a Pixabay API requirement)
- Pixabay attribution links, as required by the API terms
- Unit tests (XCTest) that run against a mock service, thanks to protocol-based dependency injection

## Roadmap

- [x] Photo grid
- [x] Photo detail screen
- [x] Like and save favorites (stored locally)
- [x] Video feed with vertical swipe
- [x] Unit tests with a mock service
- [x] App icon and screenshots

## Built with

- Swift and SwiftUI
- MVVM architecture (Models, ViewModels, Views, Services)
- async/await and Codable networking
- Protocol-based dependency injection, so the API service can be replaced with a mock
- API key kept out of the repository (git-ignored xcconfig file mapped through Info.plist)

## Getting started

1. Clone this repository.
2. Get a free API key at https://pixabay.com/api/docs/
3. Copy `Secrets.example.xcconfig` to `Secrets.xcconfig` in the project root (next to `Lumio.xcodeproj`) and replace the placeholder with your key. This file is ignored by Git.
4. Open `Lumio.xcodeproj` in Xcode and run the app on an iPhone simulator.

## Credits

Photos provided by [Pixabay](https://pixabay.com).
