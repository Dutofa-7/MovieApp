import Foundation
import SwiftUI

@MainActor
final class MovieCardViewModel: ObservableObject {
    @Published var isPressed: Bool = false

    let title: String
    let year: String
    let posterURL: String

    init(title: String, year: String, posterURL: String) {
        self.title = title
        self.year = year
        self.posterURL = posterURL
    }

    func press() {
        isPressed = true
    }

    func release() {
        isPressed = false
    }
}
