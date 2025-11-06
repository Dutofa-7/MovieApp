import SwiftUI

@MainActor
final class ThemeManager: ObservableObject {
    @AppStorage("isDarkMode") var isDarkMode: Bool = false {
        didSet { updateAppearance() }
    }

    init() { updateAppearance() }

    private func updateAppearance() {
        let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene
        scene?.windows.forEach { window in
            window.overrideUserInterfaceStyle = isDarkMode ? .dark : .light
        }
    }

    func toggleTheme() {
        isDarkMode.toggle()
    }
}
