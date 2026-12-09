import SwiftUI

struct SongListView: View {
    
    @Environment(TrackStore.self) private var trackStore
    
    @State private var searchText = ""
    var body: some View {
        @State var searchState = trackStore.state
        NavigationStack {
            switch (searchState){
                case .loaded(let tracks):
                    List{
                        ForEach(tracks, id: \.id){ track in
                            NavigationLink(destination: SwiftUIView()) {
                                HStack {
                                    Image(systemName: "photo")
                                    VStack(alignment: .leading) {
                                        Text(track.trackName!)
                                    }
                                }
                            }
                        }
                    }
                    .navigationTitle("Rooms")
                    .searchable(text: $searchText, prompt: "Search for a song...")
                    .onSubmit(of: .search) { trackStore.searchTracks(search: searchText, type: "song")}
                case .idle:
                    List{

                    }
                    .navigationTitle("Rooms")
                    .searchable(text: $searchText, prompt: "Search for a song...")
                    .onSubmit(of: .search) { trackStore.searchTracks(search: searchText, type: "song")}
                case .loading:
                    Text("Loading...")
                    
                case .error(let error):
                    Text(error)
                }
        }
    }
}

#Preview {
    SongListView().environment(TrackStore())
}
