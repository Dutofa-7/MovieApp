import Foundation

struct Movie: Identifiable {
    let id = UUID()
    let title: String
    let year: String
    let imdbID: String
    let movieType: String
    let poster: String
    let genre: String?
}
