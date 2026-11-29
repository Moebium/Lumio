import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            PhotoGridView()
                .tabItem {
                    Label("Photos", systemImage: "photo.on.rectangle")
                }
            
            VideoFeedView()
                .tabItem {
                    Label("Videos", systemImage: "play.rectangle")
                }
            
            SavedView()
                .tabItem {
                    Label("Saved", systemImage: "heart")
                }
        }
    }
}
