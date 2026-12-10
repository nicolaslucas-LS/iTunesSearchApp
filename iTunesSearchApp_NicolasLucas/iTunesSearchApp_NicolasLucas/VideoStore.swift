import SwiftUI
import Observation

@Observable

class VideoStore{
    var state = APIState.idle
    
    func searchVideos(search:String) {
        guard self.state != .loading else {return}
        Task{
            self.state = APIState.loading
            
            
            do{
                let tracks = try await APIService.fetchTracks(search: search, type: "video")
                self.state = .loaded(tracks)
            }catch{
                self.state = .error(error.localizedDescription)
                print(error)
            }
        }
    }
    
}

