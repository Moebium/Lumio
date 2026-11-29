# Lumio

A SwiftUI photo feed app for iOS, powered by the Pixabay API.

## Features

- Photo grid with square tiles, loaded from the Pixabay API
- Loading and error states, plus a placeholder icon when a single photo fails to load
- Results cached on the device for 24 hours (a Pixabay API requirement)
- Pixabay attribution link, as required by the API terms

## Roadmap

- [x] Photo grid
- [ ] Photo detail screen
- [ ] Like and save favorites (stored locally)
- [ ] Video feed with vertical swipe
- [ ] Unit tests with a mock service
- [ ] App icon and screenshots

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
