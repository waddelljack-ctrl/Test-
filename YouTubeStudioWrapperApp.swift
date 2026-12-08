import SwiftUI

@main
struct YouTubeStudioWrapperApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .ignoresSafeArea()          // full-screen web view
        }
    }
}