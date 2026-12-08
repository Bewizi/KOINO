import SwiftUI

struct AppRootView: View {
    var body: some View {
        NavigationStack {
            AppFoundationView()
        }
    }
}

private struct AppFoundationView: View {
    var body: some View {
        VStack(spacing: KoinoSpacing.lg) {
            Image(systemName: "person.3.fill")
                .font(.system(size: 42, weight: .semibold))
                .foregroundStyle(KoinoColor.accent)

            Text("Koino")
                .koinoTitle()

            Text("App foundation ready")
                .koinoBody()
                .foregroundStyle(KoinoColor.textSecondary)
            
            Text("Welcome")
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.horizontal, KoinoSpacing.screenHorizontal)
        .background(KoinoColor.background.ignoresSafeArea())
        .navigationTitle("Koino")
    }
}

