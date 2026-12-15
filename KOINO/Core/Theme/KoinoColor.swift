import SwiftUI

enum KoinoColor {
    static let primary = Color(hex: 0x5146E5)
    static let onPrimary = Color.white
    static let primaryHover = Color(hex: 0x3522CB)
    static let secondary = Color(hex: 0xEEECFF)
    static let onSecondary = Color(hex: 0x1F00A4)
    static let background = Color(hex: 0xF8F9FC)
    static let onBackground = Color(hex: 0x171923)
    static let surface = Color.white
    static let onSurface = Color(hex: 0x171923)
    static let surfaceContainerLow = Color(hex: 0xF1F3F9)
    static let surfaceContainer = Color(hex: 0xE8EBF4)
    static let surfaceContainerHigh = Color(hex: 0xDEE2F3)
    static let onSurfaceVariant = Color(hex: 0x5A5E6C)
    static let textSecondary = Color(hex: 0x777B8A)
    static let outline = Color(hex: 0xC2C6D6)
    static let outlineVariant = Color(hex: 0xE4E6F0)
    static let success = Color(hex: 0x249B68)
    static let successContainer = Color(hex: 0xE6F7EF)
    static let error = Color(hex: 0xBA1A1A)
    static let depths = Color(hex: 0x005233)
    

    // Compatibility aliases for existing views.
    static let accent = primary
    static let accentSecondary = secondary
    static let textPrimary = onBackground
    static let divider = outlineVariant
}

private extension Color {
    init(hex: UInt, opacity: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: opacity
        )
    }
}
