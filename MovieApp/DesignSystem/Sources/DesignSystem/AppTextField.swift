import SwiftUI

public struct AppTextField: View {
    public var placeholder: String
    @Binding public var text: String

    public init(_ placeholder: String, text: Binding<String>) {
        self.placeholder = placeholder
        self._text = text
    }

    public var body: some View {
        TextField(placeholder, text: $text)
            .padding()
            .background(Color(.secondarySystemBackground))
            .cornerRadius(8)
    }
}
