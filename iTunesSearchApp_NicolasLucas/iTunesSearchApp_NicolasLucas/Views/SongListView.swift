import SwiftUI

struct SongListView: View {
    
    @Environment(SongStore.self) private var songStore
    
    @State private var songSearchText = ""
    var body: some View {
        @State var songSearchState = songStore.state
        
        NavigationStack {
            switch (songSearchState){
            case .loaded(let songs):
                List{
                    if songs.isEmpty {
                        Text("No results found, please try again.")
                    } else {
                        ForEach(songs, id: \.id){ song in
                            NavigationLink(destination: SongDetailsView(song: song)) {
                                HStack {
                                    if ((song.artworkUrl100) != nil){
                                        AsyncImage(url: URL(string: song.artworkUrl100!)){phase in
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
                                        Text(song.trackName).foregroundStyle(.primary)
                                        Text(song.artistName ?? "Unknown Artist")
                                            .foregroundStyle(.secondary)
                                        Text(song.collectionName ?? "No Collection").foregroundStyle(.tertiary)
                                    }
                                }
                            }
                        }
                    }
                }
                .navigationTitle("Song Explorer")
                .searchable(text: $songSearchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search for a song...")
                .onSubmit(of: .search) { songStore.searchSongs(search: songSearchText)}
            case .idle:
                Spacer(minLength: 50)
                Text("Start searching for songs to play!")
                List{

                }
                .navigationTitle("Song Explorer")
                .searchable(text: $songSearchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search for a song...")
                .onSubmit(of: .search) { songStore.searchSongs(search: songSearchText)}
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
