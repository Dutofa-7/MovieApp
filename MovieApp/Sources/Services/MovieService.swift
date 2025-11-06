import Foundation

protocol MovieServiceProtocol {
    func searchMovies(query: String) async throws -> [Movie]
    func fetchMovieDetail(id: String) async throws -> MovieDetail
}

struct MovieService: MovieServiceProtocol {
    private let apiKey = "4d7be046"

    func searchMovies(query: String) async throws -> [Movie] {
        guard let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "https://www.omdbapi.com/?s=\(encodedQuery)&apikey=\(apiKey)") else {
            throw URLError(.badURL)
        }

        let (data, _) = try await URLSession.shared.data(from: url)
        let result = try JSONDecoder().decode(SearchResult.self, from: data)
        return result.search
    }

    func fetchMovieDetail(id: String) async throws -> MovieDetail {
        guard let url = URL(string: "https://www.omdbapi.com/?i=\(id)&apikey=\(apiKey)") else {
            throw URLError(.badURL)
        }

        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode(MovieDetail.self, from: data)
    }
}

struct SearchResult: Codable {
    let search: [Movie]
    enum CodingKeys: String, CodingKey { case search = "Search" }
}
