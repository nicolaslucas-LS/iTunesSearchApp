import SwiftUI

struct SongDetailsView: View {
    let song: Track
    var body: some View {
        ScrollView{
            if ((song.artworkUrl100) != nil){
                AsyncImage(url: URL(string: song.artworkUrl100!)){phase in
                    if let image = phase.image {
                        image.resizable()
                            .scaledToFit()
                            .containerRelativeFrame(.vertical) { size, axis in
                                size * 0.5
                            }.cornerRadius(5)
                    } else if phase.error != nil {
                        Image(systemName: "photo").resizable()
                            .scaledToFit()
                            .containerRelativeFrame(.vertical) { size, axis in
                                size * 0.5
                            }.cornerRadius(5)
                    } else {
                        ProgressView().progressViewStyle(.circular)
                    }
                }
            } else {
                Image(systemName: "photo").resizable()
                    .scaledToFit()
                    .containerRelativeFrame(.vertical) { size, axis in
                        size * 0.5
                    }.cornerRadius(5)
            }
            Text(song.trackName).font(.largeTitle).bold()
            Text(song.collectionName ?? "No Collection").foregroundStyle(.secondary)
            Text(song.artistName ?? "Unknown Artist").font(.title2)
            VStack{
                HStack{
                    Text("Duration:").bold()
                    Spacer()
                    Text(song.getFormattedTime())
                }
                Divider()
                HStack{
                    Text("Genre:").bold()
                    Spacer()
                    Text(song.primaryGenreName ?? "N/A")
                }
                Divider()
                HStack{
                    Text("Release Date:").bold()
                    Spacer()
                    Text(song.getFormattedRelease())
                }
            }.padding(.horizontal, 30).padding(.vertical, 50)
            HStack{
                Text("Price:").font(.title2).bold()
                Text(song.getFormattedPrice()).font(.title2)
            }
            
        }
        
    }
}
