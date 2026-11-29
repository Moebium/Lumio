import SwiftUI

@main
struct LumioApp: App {
    @StateObject private var favorites = FavoritesStore()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(favorites)
        }
    }
}
