import Foundation

struct Game: Codable {

    let title: String?
    let type: String?
    let description: String?
    let image: String?
    let gameURL: String?

    enum CodingKeys: String, CodingKey {
        case title = "name"
        case type = "category"
        case description = "description"
        case image = "thumb"
        case gameURL = "url"
    }
}
