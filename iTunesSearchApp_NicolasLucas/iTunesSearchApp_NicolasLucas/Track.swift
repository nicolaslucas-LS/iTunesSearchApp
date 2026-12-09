import Foundation

struct Track: Identifiable, Equatable, Codable{
    let id: Int

    var trackName: String?
    var artistName: String?
    var primaryGenreName: String?
    var releaseDate: String?
    var artworkUrl100: String?
    
    var previewUrl: String?
    
    var collectionName: String?
    var trackTimeMillis: Int?
    var trackPrice: Double?
    var currency: String?
    
    enum CodingKeys: String, CodingKey {
        case id = "trackId"
        case trackName
        case artistName
        case collectionName
        case artworkUrl100
        case releaseDate
        case primaryGenreName
        case trackTimeMillis
        case trackPrice
        case currency
        case previewUrl
    }
}



