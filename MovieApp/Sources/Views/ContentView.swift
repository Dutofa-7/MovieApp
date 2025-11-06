import SwiftUI
import DesignSystem

struct ContentView: View {
    @StateObject private var viewModel = MovieSearchViewModel(service: MovieService()) // Passe à MockMovieService() pour test offline

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                AppTextField("Rechercher un film...", text: $viewModel.query)

                PrimaryButton("Rechercher") {
                    Task { await viewModel.search() }
                }

                List(viewModel.movies) { movie in
                    NavigationLink(destination: MovieDetailView(movieID: movie.imdbID)) {
                        MovieCard(title: movie.title, year: movie.year, posterURL: movie.poster)
                    }
                }
                .listStyle(.plain)

                if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .padding()
                }
            }
            .padding()
            .navigationTitle("Films")
        }
    }
}
