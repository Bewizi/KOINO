import SwiftUI

enum KoinoFont {
    static let displayLarge = Font.system(size: 28, weight: .bold)
    static let headlineLarge = Font.system(size: 24, weight: .bold)
    static let headlineMedium = Font.system(size: 20, weight: .semibold)
    static let titleLarge = Font.system(size: 17, weight: .semibold)
    static let titleMedium = Font.system(size: 15, weight: .semibold)
    static let bodyLarge = Font.system(size: 16, weight: .regular)
    static let bodyMedium = Font.system(size: 14, weight: .regular)
    static let labelLarge = Font.system(size: 15, weight: .semibold)
    static let labelMedium = Font.system(size: 13, weight: .medium)
    static let labelSmall = Font.system(size: 11, weight: .semibold)

    static let title = displayLarge
    static let heading = headlineMedium
    static let body = bodyLarge
    static let bodyEmphasized = labelLarge
    static let caption = labelSmall
}

extension View {
    func koinoTitle() -> some View {
        font(KoinoFont.title)
            .foregroundStyle(KoinoColor.textPrimary)
    }

    func koinoHeading() -> some View {
        font(KoinoFont.heading)
            .foregroundStyle(KoinoColor.textPrimary)
    }

    func koinoBody() -> some View {
        font(KoinoFont.body)
            .foregroundStyle(KoinoColor.textPrimary)
    }
    
    func koinoBodyMedium() -> some View {
        font(KoinoFont.bodyMedium)
            .foregroundStyle(KoinoColor.onSurfaceVariant)
    }
    
    func koinoTitleMedium() -> some View {
        font(KoinoFont.titleMedium)
            .foregroundStyle(KoinoColor.primary)
    }
    
}
