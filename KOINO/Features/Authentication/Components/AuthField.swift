import SwiftUI

struct AuthField<Content: View>: View {
    let title: String
    let content: Content

    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: KoinoSpacing.sm) {
            Text(title)
                .font(KoinoFont.titleMedium)
                .foregroundStyle(KoinoColor.onBackground)

            content
                .font(KoinoFont.bodyLarge)
                .foregroundStyle(KoinoColor.onSurface)
                .padding(.horizontal, KoinoSpacing.lg)
                .frame(minHeight: 58)
                .background(KoinoColor.surface)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                .overlay {
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .stroke(KoinoColor.outlineVariant, lineWidth: 1)
                }
        }
    }
}

struct AuthValidationMessage: View {
    let message: String

    var body: some View {
        Label(message, systemImage: "exclamationmark.circle.fill")
            .font(KoinoFont.bodyMedium)
            .foregroundStyle(KoinoColor.error)
    }
}
