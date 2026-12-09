import SwiftUI
import Observation

@Observable

class TrackStore{
    var state = APIState.idle
    
    func searchTracks(search:String, type:String) {
        guard self.state != .loading else {return}
        Task{
            self.state = APIState.loading
            
            
            do{
                let tracks = try await APIService.fetchTracks(search: search, type: type)
                self.state = .loaded(tracks)
            }catch{
                self.state = .error(error.localizedDescription)
            }
        }
    }
    
}

