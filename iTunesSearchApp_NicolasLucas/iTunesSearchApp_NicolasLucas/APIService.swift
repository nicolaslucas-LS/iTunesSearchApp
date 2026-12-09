import Foundation

struct APIService{
    
    
    static func fetchTracks(search: String, type: String) async throws -> [Track]{
        guard let baseURL = URL(string: "https://itunes.apple.com/search") else {throw APIError.invalidURL}
        
        let trackMedia = type == "song" ? "music" : "musicVideo"
        let trackEntity = type == "song" ? "song" : "musicVideo"
        
        let trackURL = baseURL.appending(queryItems: [URLQueryItem(name: "term", value: search),
                                                      URLQueryItem(name: "media", value: trackMedia),
                                                      URLQueryItem(name: "entity", value: trackEntity)])

        
        do{
            let (data, response) = try await URLSession.shared.data(from: trackURL)
            let json = try JSONSerialization.jsonObject(with: data) as! [String: Any]
            let welcome = try JSONDecoder().decode(Welcome.self, from: data)
            	
            var tracks: [Track] = welcome.results
            
            return tracks
        } catch{
            throw error
        }
    
    }
}
