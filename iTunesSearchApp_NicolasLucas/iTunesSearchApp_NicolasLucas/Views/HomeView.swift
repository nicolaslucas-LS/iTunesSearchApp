import Foundation
import SwiftUI

struct HomeView: View {
    @State private var songStore = SongStore()
    @State private var videoStore = VideoStore()
    
    var body: some View{
        TabView{
            Tab("Song Explorer", systemImage: "music.note.list"){
                SongListView().environment(songStore)
            }
            Tab("Music Videos", systemImage: "play.rectangle.fill"){
                VideoListView().environment(videoStore)
            }
        }
    }
}
