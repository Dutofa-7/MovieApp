import SwiftUI

public struct MovieCard: View {
    let title: String
    let year: String
    let posterURL: String

    public init(title: String, year: String, posterURL: String) {
        self.title = title
        self.year = year
        self.posterURL = posterURL
    }

    public var body: some View {
        HStack(spacing: 16) {
            if let url = URL(string: posterURL) {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .empty: ProgressView()
                    case .success(let image): image.resizable().scaledToFit()
                    case .failure: Image(systemName: "photo").resizable().scaledToFit()
                    @unknown default: EmptyView()
                    }
                }
                .frame(width: 60, height: 90)
                .cornerRadius(4)
            } else {
                Image(systemName: "photo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 60, height: 90)
                    .foregroundColor(.gray)
            }

            VStack(alignment: .leading) {
                Text(title)
                    .font(.headline)
                    .lineLimit(2)
                Text(year)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}
