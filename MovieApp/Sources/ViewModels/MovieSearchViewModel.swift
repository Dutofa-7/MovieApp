import Foundation

@MainActor
final class MovieSearchViewModel: ObservableObject {
    @Published var query = ""
    @Published var movies: [Movie] = []
    @Published var errorMessage: String?

    private let service: MovieServiceProtocol

    var filteredMovies: [Movie] {
        guard !query.isEmpty else { return movies }
        return movies.filter { $0.title.localizedCaseInsensitiveContains(query) }
    }

    init(service: MovieServiceProtocol = MovieService()) {
        self.service = service
    }

    func search() async {
        guard !query.isEmpty else { return }
        do {
            movies = try await service.searchMovies(query: query)
            errorMessage = nil
        } catch {
            errorMessage = "Erreur lors de la recherche : \(error.localizedDescription)"
        }
    }
}
