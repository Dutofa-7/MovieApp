import SwiftUI

public struct MovieCard: View {
    @StateObject private var viewModel: MovieCardViewModel

    public init(title: String, year: String, posterURL: String) {
        _viewModel = StateObject(wrappedValue: MovieCardViewModel(title: title, year: year, posterURL: posterURL))
    }

    public var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: URL(string: viewModel.posterURL)) { phase in
                switch phase {
                case .empty: Color.gray.opacity(0.3)
                case .success(let image): image.resizable().scaledToFill()
                case .failure: Image(systemName: "photo").resizable().scaledToFit().foregroundColor(.gray)
                @unknown default: EmptyView()
                }
            }
            .frame(width: 60, height: 90)
            .cornerRadius(AppTheme.cornerRadius)
            .shadow(radius: 2)
            .scaleEffect(viewModel.isPressed ? 0.95 : 1.0)
            .animation(.spring(), value: viewModel.isPressed)
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { _ in viewModel.press() }
                    .onEnded { _ in viewModel.release() }
            )

            VStack(alignment: .leading, spacing: 4) {
                Text(viewModel.title).font(.headline)
                Text(viewModel.year).font(.subheadline).foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding(.vertical, 4)
    }
}
