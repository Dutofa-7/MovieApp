import Foundation

struct MockMovieService: MovieServiceProtocol {
    func searchMovies(query: String) async throws -> [Movie] {
        return [
            Movie(title: "Inception", year: "2010", imdbID: "tt1375666", type: "movie",
                  poster: "https://m.media-amazon.com/images/M/MV5BM2MyNjYxNmYtYTAwNy00ZjQ5LWFmNTEtODM1ZmRlZjI2YmY3XkEyXkFqcGdeQXVyNzkwMjQ5NzM@._V1_SX300.jpg"),
            Movie(title: "Interstellar", year: "2014", imdbID: "tt0816692", type: "movie",
                  poster: "https://m.media-amazon.com/images/M/MV5BZjdkOTU3MDktNDlmZC00ZGE0LWI2YjgtMzUyYjljZjE4NjFkXkEyXkFqcGdeQXVyNjUxMjc1OTM@._V1_SX300.jpg")
        ]
    }

    func fetchMovieDetail(id: String) async throws -> MovieDetail {
        return MovieDetail(
            title: "Inception", year: "2010", genre: "Sci-Fi, Action",
            plot: "Un voleur qui infiltre les rêves doit accomplir l'impossible : implanter une idée dans l'esprit de sa cible.",
            poster: "https://m.media-amazon.com/images/M/MV5BM2MyNjYxNmYtYTAwNy00ZjQ5LWFmNTEtODM1ZmRlZjI2YmY3XkEyXkFqcGdeQXVyNzkwMjQ5NzM@._V1_SX300.jpg"
        )
    }
}
