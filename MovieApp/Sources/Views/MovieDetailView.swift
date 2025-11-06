import SwiftUI

struct MovieDetailView: View {
    let movieID: String
    @StateObject private var viewModel = MovieDetailViewModel()

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                if let detail = viewModel.movieDetail {
                    if let posterURL = detail.poster, let url = URL(string: posterURL) {
                        AsyncImage(url: url) { phase in
                            switch phase {
                            case .empty:
                                ProgressView()
                                    .frame(height: 300)
                                    .frame(maxWidth: .infinity)
                            case .success(let image):
                                image.resizable()
                                    .scaledToFit()
                                    .frame(height: 300)
                                    .cornerRadius(12)
                                    .frame(maxWidth: .infinity)
                            case .failure:
                                Image(systemName: "photo")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 300)
                                    .foregroundColor(.gray)
                                    .frame(maxWidth: .infinity)
                            @unknown default:
                                EmptyView()
                            }
                        }
                    } else {
                        Image(systemName: "photo")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 300)
                            .foregroundColor(.gray)
                            .frame(maxWidth: .infinity)
                    }

                    Text(detail.title)
                        .font(.title)
                        .bold()

                    HStack {
                        Text(detail.year)
                        if let genre = detail.genre {
                            Text("• \(genre)")
                        }
                    }
                    .foregroundColor(.secondary)

                    if let plot = detail.plot {
                        Text(plot).padding(.top, 8)
                    }
                } else if viewModel.isLoading {
                    ProgressView("Chargement...")
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding()
                } else if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding()
                }

                Spacer()
            }
            .padding()
        }
        .navigationTitle("Détails")
        .navigationBarTitleDisplayMode(.inline)
        .task { await viewModel.fetchMovieDetail(id: movieID) }
    }
}
