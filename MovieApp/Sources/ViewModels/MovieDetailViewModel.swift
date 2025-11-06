import Foundation

@MainActor
final class MovieDetailViewModel: ObservableObject {
    @Published var movieDetail: MovieDetail?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let service: MovieServiceProtocol

    init(service: MovieServiceProtocol = MovieService()) {
        self.service = service
    }

    func fetchMovieDetail(id: String) async {
        isLoading = true
        defer { isLoading = false }

        do {
            let detail = try await service.fetchMovieDetail(id: id)
            self.movieDetail = detail
            self.errorMessage = nil
        } catch {
            self.errorMessage = "Impossible de charger les détails : \(error.localizedDescription)"
        }
    }
}
