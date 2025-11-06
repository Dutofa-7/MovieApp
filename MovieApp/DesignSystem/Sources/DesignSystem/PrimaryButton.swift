import SwiftUI

public struct PrimaryButton: View {
    @StateObject private var viewModel = PrimaryButtonViewModel()
    let title: String
    let action: () -> Void

    public init(_ title: String, action: @escaping () -> Void) {
        self.title = title
        self.action = action
    }

    public var body: some View {
        Button(action: {
            if viewModel.isEnabled {
                action()
            }
        }) {
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(viewModel.isEnabled ? AppTheme.primaryColor : Color.gray)
                .cornerRadius(AppTheme.cornerRadius)
        }
    }
}
