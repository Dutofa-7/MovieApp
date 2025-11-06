import Foundation
import SwiftUI

@MainActor
final class PrimaryButtonViewModel: ObservableObject {
    @Published var isEnabled: Bool = true

    func toggleEnabled() {
        isEnabled.toggle()
    }
}
