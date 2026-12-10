import SwiftUI
import AVKit

struct VideoDetailsView: View {
    let video: Track
    @State private var player: AVPlayer?
    
    var body: some View {
                if ((video.previewUrl) != nil){
                    VideoPlayer(player: player){
                        VStack{
                            HStack{
                                Text(video.trackName).foregroundStyle(.primary)
                                Spacer()
                                Text(video.getFormattedRelease()).foregroundStyle(.secondary)
                            }
                            HStack{
                                Text(video.artistName ?? "Unknown Artist").foregroundStyle(.secondary)
                                Spacer()
                            }
                            HStack{
                                Text(video.primaryGenreName ?? "N/A").foregroundStyle(.secondary)
                                Spacer()
                            }
                        }.padding(25)
                        Spacer()
                    }
                        .cornerRadius(10)
                        .task {
                            if let url = URL(string: video.previewUrl!) {
                                player = AVPlayer(url: url)
                            }
                        }
                } else {
                    Text("Video could not be found, please try again later.").font(.headline)
                }
        
    }
}
