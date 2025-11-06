import SwiftUI
import Foundation

@MainActor
class MovieSearchViewModel: ObservableObject {
    enum SortOrder: String, CaseIterable, Identifiable {
        var id: String { rawValue }
        case titleAsc = "Titre ↑"
        case titleDesc = "Titre ↓"
        case yearAsc = "Année ↑"
        case yearDesc = "Année ↓"
    }

    @Published var query: String = ""
    @Published var filteredMovies: [Movie] = []
    @Published var isLoading: Bool = false
    @Published var selectedSort: SortOrder = .titleAsc

    private let service: MovieServiceProtocol
    private var currentPage = 1
    private var isLastPage = false
    private let defaultQuery = "the lo"

    init(service: MovieServiceProtocol) {
        self.service = service
    }

    func loadInitialMovies() async {
        filteredMovies = []
        currentPage = 1
        isLastPage = false

        isLoading = true
        defer { isLoading = false }

        do {
            while filteredMovies.count < 30 && !isLastPage {
                let movies = try await service.searchMovies(query: defaultQuery, page: currentPage)
                if movies.isEmpty { isLastPage = true; break }
                filteredMovies.append(contentsOf: movies)
                currentPage += 1
            }
            sortMovies()
        } catch {
            print("Erreur loadInitialMovies:", error)
        }
    }

    // Recherche utilisateur ou pagination
    func search(reset: Bool = false) async {
        let searchQuery = query.isEmpty ? defaultQuery : query

        if reset {
            currentPage = 1
            isLastPage = false
            filteredMovies = []
        }

        guard !isLastPage else { return }

        isLoading = true
        defer { isLoading = false }

        do {
            let movies = try await service.searchMovies(query: searchQuery, page: currentPage)
            if movies.isEmpty { isLastPage = true }
            filteredMovies.append(contentsOf: movies)
            sortMovies()
            currentPage += 1
        } catch {
            print("Erreur search:", error)
        }
    }

    // Trier les films selon le tri sélectionné
    func sortMovies() {
        switch selectedSort {
        case .titleAsc: filteredMovies.sort { $0.title < $1.title }
        case .titleDesc: filteredMovies.sort { $0.title > $1.title }
        case .yearAsc: filteredMovies.sort { $0.year < $1.year }
        case .yearDesc: filteredMovies.sort { $0.year > $1.year }
        }
    }
}
