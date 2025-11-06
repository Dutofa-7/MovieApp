import SwiftUI

public struct AppTextField: View {
    @StateObject private var viewModel = AppTextFieldViewModel()
    let placeholder: String
    @Binding var text: String

    public init(_ placeholder: String, text: Binding<String>) {
        self.placeholder = placeholder
        self._text = text
    }

    public var body: some View {
        TextField(placeholder, text: $viewModel.text)
            .padding(12)
            .background(AppTheme.secondaryColor)
            .cornerRadius(AppTheme.cornerRadius)
            .overlay(RoundedRectangle(cornerRadius: AppTheme.cornerRadius).stroke(Color.gray.opacity(0.3)))
            .padding(.horizontal)
            .onChange(of: viewModel.text) { _, newValue in
                text = newValue
            }
    }
}
