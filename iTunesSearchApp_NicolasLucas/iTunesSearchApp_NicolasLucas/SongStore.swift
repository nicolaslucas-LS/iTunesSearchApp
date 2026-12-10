import SwiftUI
import Observation

@Observable

class SongStore{
    var state = APIState.idle
    
    func searchSongs(search:String) {
        guard self.state != .loading else {return}
        Task{
            self.state = APIState.loading
            
            
            do{
                let tracks = try await APIService.fetchTracks(search: search, type: "song")
                self.state = .loaded(tracks)
            }catch{
                self.state = .error(error.localizedDescription)
            }
        }
    }
    
}

