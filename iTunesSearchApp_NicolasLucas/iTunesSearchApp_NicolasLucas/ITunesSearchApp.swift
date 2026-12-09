import SwiftUI

@main struct MyApp: App {
    @State private var trackStore = TrackStore()
    
    var body: some Scene {
        WindowGroup {
            SongListView().environment(trackStore)
        }
    }
}
