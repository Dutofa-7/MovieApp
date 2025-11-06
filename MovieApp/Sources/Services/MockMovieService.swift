import Foundation

struct MockMovieService: MovieServiceProtocol {
    func searchMovies(query: String, page: Int = 1) async throws -> [Movie] {
        return [
            Movie(title: "The Lord of the Rings: The Fellowship of the Ring", year: "2001",
                  imdbID: "tt0120737", movieType: "movie",
                  poster: "https://...poster1.jpg", genre: "Adventure, Fantasy"),
            Movie(title: "The Lord of the Rings: The Two Towers", year: "2002",
                  imdbID: "tt0167261", movieType: "movie",
                  poster: "https://...poster2.jpg", genre: "Adventure, Fantasy"),
            Movie(title: "Inception", year: "2010",
                  imdbID: "tt1375666", movieType: "movie",
                  poster: "https://...inception.jpg", genre: "Action, Sci-Fi")
        ]
    }

    func fetchMovieDetail(id: String) async throws -> MovieDetail {
        return MovieDetail(
            title: "Inception",
            year: "2010",
            genre: "Sci-Fi, Action",
            plot: "Un voleur ...",
            poster: "https://...inception.jpg"
        )
    }
}

