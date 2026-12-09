import Foundation

struct Welcome: Codable {
    let resultCount: Int
    let results: [Track]

    enum CodingKeys: String, CodingKey {
        case resultCount = "resultCount"
        case results = "results"
    }
}
