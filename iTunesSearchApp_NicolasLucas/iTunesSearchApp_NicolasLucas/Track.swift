import Foundation

struct Track: Identifiable, Equatable, Codable{
    let id: Int

    var trackName: String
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
    
    func getFormattedTime() -> String{
        if (trackTimeMillis != nil){
            let totalTimeSeconds = Int(trackTimeMillis! / 1000)
            let timeSeconds = totalTimeSeconds % 60
            let timeMinutes = Int(totalTimeSeconds / 60)
            
            return String(format: "%02d", timeMinutes) + ":" + String(format: "%02d", timeSeconds)
        } else {
            return "N/A"
        }
    }
    
    func getFormattedRelease()-> String{
        if (releaseDate != nil){
            let dateFormatter = DateFormatter()
          dateFormatter.locale = Locale(identifier: "en_US_POSIX")
          dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ssZ"
          let date = dateFormatter.date(from:releaseDate!)!
            return date.formatted(date:.abbreviated, time: .omitted)
        } else {
            return "N/A"
        }
    }
    
    func getFormattedPrice() -> String{
        if (trackPrice != nil && currency != nil){
            return currency! + " " + String(trackPrice!)
        } else {
            return "Price not available"
        }
    }
}



