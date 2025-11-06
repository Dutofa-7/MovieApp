import Foundation
import SwiftUI

@MainActor
final class AppTextFieldViewModel: ObservableObject {
    @Published var text: String = ""
    
    // Logique utile : validation simple
    var isEmpty: Bool {
        text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    func clear() {
        text = ""
    }
}
