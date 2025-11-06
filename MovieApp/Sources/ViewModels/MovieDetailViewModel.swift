import Foundation

@MainActor
final class MovieDetailViewModel: ObservableObject {
    @Published var movieDetail: MovieDetail?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let service: MovieServiceProtocol
    private let movieID: String

    init(movieID: String, service: MovieServiceProtocol = MovieService()) {
        self.movieID = movieID
        self.service = service
    }

    func fetchDetail() async {
        isLoading = true
        defer { isLoading = false }

        do {
            movieDetail = try await service.fetchMovieDetail(id: movieID)
        } catch {
            errorMessage = "Impossible de charger les détails."
        }
    }
}
