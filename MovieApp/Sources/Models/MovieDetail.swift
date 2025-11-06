import Foundation

struct MovieDetail: Codable {
    let title: String
    let year: String
    let genre: String?
    let plot: String?
    let poster: String?

    enum CodingKeys: String, CodingKey {
        case title = "Title"
        case year = "Year"
        case genre = "Genre"
        case plot = "Plot"
        case poster = "Poster"
    }
}
