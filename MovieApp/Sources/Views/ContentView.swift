import SwiftUI
import DesignSystem

struct ContentView: View {
    @StateObject private var viewModel = MovieSearchViewModel(service: MovieService())
    @EnvironmentObject var themeManager: ThemeManager

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                searchField
                sortPicker
                Divider()
                moviesList
            }
            .padding()
            .navigationTitle("Films")
            .toolbar { toolbarContent }
            .task {
                await viewModel.loadInitialMovies()
            }
        }
    }
}

private extension ContentView {

    var searchField: some View {
        AppTextField("Rechercher un film...", text: $viewModel.query)
            .onChange(of: viewModel.query) { _ in
                Task { await viewModel.search(reset: true) }
            }
    }

    var sortPicker: some View {
        Picker("Trier par", selection: $viewModel.selectedSort) {
            ForEach(MovieSearchViewModel.SortOrder.allCases) { sort in
                Text(sort.rawValue).tag(sort)
            }
        }
        .pickerStyle(.menu)
        .padding(.horizontal)
        .onChange(of: viewModel.selectedSort) { _ in
            viewModel.sortMovies()
        }
    }

    var moviesList: some View {
        Group {
            if viewModel.isLoading && viewModel.filteredMovies.isEmpty {
                ProgressView("Chargement...")
            } else if viewModel.filteredMovies.isEmpty {
                VStack(spacing: 8) {
                    Text("Aucun film trouvé").foregroundColor(.secondary)
                }
            } else {
                List(viewModel.filteredMovies) { movie in
                    NavigationLink(destination: MovieDetailView(movieID: movie.imdbID)) {
                        MovieCard(title: movie.title, year: movie.year, posterURL: movie.poster)
                            .onAppear {
                                if movie.imdbID == viewModel.filteredMovies.last?.imdbID {
                                    Task { await viewModel.search() }
                                }
                            }
                    }
                }
                .listStyle(.plain)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }

    var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .navigationBarTrailing) {
            PrimaryButton(action: { themeManager.toggleTheme() }) {
                Image(systemName: themeManager.isDarkMode ? "moon.fill" : "sun.max.fill")
                    .foregroundColor(themeManager.isDarkMode ? .yellow : .blue)
            }
        }
    }
}
