import SwiftUI

struct VideoListView: View {
    
    @Environment(VideoStore.self) private var videoStore
    
    @State private var videoSearchText = ""
    var body: some View {
        @State var videoSearchState = videoStore.state
        
        NavigationStack {
            switch (videoSearchState){
            case .loaded(let videos):
                List{
                    if videos.isEmpty {
                        Text("No results found, please try again.")
                    } else {
                        ForEach(videos, id: \.id){ video in
                            NavigationLink(destination: VideoDetailsView(video: video)) {
                                HStack {
                                    if ((video.artworkUrl100) != nil){
                                        AsyncImage(url: URL(string: video.artworkUrl100!)){phase in
                                            if let image = phase.image {
                                                image.resizable()
                                                    .frame(width: 128, height: 128)
                                                    .cornerRadius(3.0)
                                            } else if phase.error != nil {
                                                Image(systemName: "photo").resizable()
                                                    .frame(width: 128, height: 128)
                                                    .cornerRadius(3.0)
                                            } else {
                                                ProgressView().progressViewStyle(.circular)
                                            }
                                        }
                                    } else {
                                        Image(systemName: "photo").resizable()
                                            .frame(width: 128, height: 128)
                                            .cornerRadius(3.0)
                                    }
                                    VStack(alignment: .leading) {
                                        Text(video.trackName).foregroundStyle(.primary)
                                        Text(video.artistName ?? "Unknown Artist")
                                            .foregroundStyle(.secondary)
                                        Text(video.getFormattedTime()).foregroundStyle(.tertiary)
                                    }
                                }
                            }
                        }
                    }
                }
                .navigationTitle("Music Videos")
                .searchable(text: $videoSearchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search for a song...")
                .onSubmit(of: .search) { videoStore.searchVideos(search: videoSearchText)}
            case .idle:
                Spacer(minLength: 50)
                Text("Look for any song's music video here!")
                List{

                }
                .navigationTitle("Music Videos")
                .searchable(text: $videoSearchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search for a song...")
                .onSubmit(of: .search) { videoStore.searchVideos(search: videoSearchText)}
            case .loading:
                ProgressView().progressViewStyle(.circular)
                
            case .error(let error):
                Text(error)
            }
        }
    }
}

#Preview {
    SongListView().environment(SongStore())
}
