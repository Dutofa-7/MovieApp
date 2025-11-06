import Foundation

protocol MovieServiceProtocol {
    func searchMovies(query: String, page: Int) async throws -> [Movie]
    func fetchMovieDetail(id: String) async throws -> MovieDetail
}

struct MovieService: MovieServiceProtocol {
    private let apiKey = "4d7be046"
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func searchMovies(query: String, page: Int = 1) async throws -> [Movie] {
        // 🔹 mot-clé par défaut si query vide
        let actualQuery = query.isEmpty ? "lord" : query
        
        guard let encodedQuery = actualQuery.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "https://www.omdbapi.com/?s=\(encodedQuery)&page=\(page)&apikey=\(apiKey)") else {
            throw URLError(.badURL)
        }

        let (data, _) = try await session.data(from: url)
        let response = try JSONDecoder().decode(MovieSearchResponse.self, from: data)

        guard response.response == "True", let items = response.search else {
            print("DEBUG: Aucun film trouvé pour \(actualQuery)")
            return []
        }

        return items.map {
            Movie(
                title: $0.Title,
                year: $0.Year,
                imdbID: $0.imdbID,
                movieType: $0.movieType,
                poster: $0.Poster,
                genre: nil
            )
        }
    }


    func fetchMovieDetail(id: String) async throws -> MovieDetail {
        guard let url = URL(string: "https://www.omdbapi.com/?i=\(id)&apikey=\(apiKey)&plot=short") else {
            throw URLError(.badURL)
        }

        let (data, _) = try await session.data(from: url)
        return try JSONDecoder().decode(MovieDetail.self, from: data)
    }
}

struct MovieSearchResponse: Codable {
    let search: [MovieSearchItem]?
    let totalResults: String?
    let response: String

    enum CodingKeys: String, CodingKey {
        case search = "Search"
        case totalResults
        case response = "Response"
    }
}

struct MovieSearchItem: Codable {
    let Title: String
    let Year: String
    let imdbID: String
    let movieType: String
    let Poster: String

    enum CodingKeys: String, CodingKey {
        case Title
        case Year
        case imdbID
        case movieType = "Type"
        case Poster
    }
}
