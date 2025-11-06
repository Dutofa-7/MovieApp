import SwiftUI
import DesignSystem

struct MovieDetailView: View {
    @StateObject private var viewModel: MovieDetailViewModel

    init(movieID: String) {
        _viewModel = StateObject(wrappedValue: MovieDetailViewModel(movieID: movieID))
    }

    var body: some View {
        VStack(spacing: 16) {
            if let detail = viewModel.movieDetail {
                AsyncImage(url: URL(string: detail.poster)) { phase in
                    switch phase {
                    case .empty: ProgressView().frame(height: 300)
                    case .success(let image): image.resizable().scaledToFit().frame(height: 300).cornerRadius(12)
                    case .failure: Image(systemName: "photo").resizable().scaledToFit().frame(height: 300).foregroundColor(.gray)
                    @unknown default: EmptyView()
                    }
                }

                Text(detail.title).font(.title2).bold()
                Text(detail.genre).foregroundColor(.secondary)
                Text(detail.plot).padding()
            } else if viewModel.isLoading {
                ProgressView("Chargement...").frame(maxHeight: .infinity)
            } else if let error = viewModel.errorMessage {
                Text(error).foregroundColor(.red)
            }

            Spacer()
        }
        .padding()
        .task { await viewModel.fetchDetail() }
        .navigationTitle("Détails du film")
    }
}
