import SwiftUI

struct KoinoEmptyState: View {
    let icon: String
    let title: String
    let message: String

    var body: some View {
        VStack(spacing: KoinoSpacing.sm) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(KoinoColor.accent)

            Text(title)
                .koinoHeading()

            Text(message)
                .koinoBody()
                .foregroundStyle(KoinoColor.textSecondary)
                .multilineTextAlignment(.center)
        }
        .padding(KoinoSpacing.lg)
    }
}
