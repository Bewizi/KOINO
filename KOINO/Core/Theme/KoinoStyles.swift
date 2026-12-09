import SwiftUI

struct KoinoPrimaryButtonStyle: ButtonStyle {
    let backgroundColor: Color
    
    init(backgroundColor: Color = KoinoColor.primary){
        self.backgroundColor = backgroundColor
    }
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(KoinoFont.bodyEmphasized)
            .foregroundStyle(KoinoColor.onPrimary)
            .frame(maxWidth: .infinity)
            .padding(.vertical, KoinoSpacing.xl)
            .background(KoinoColor.primary)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            .opacity(configuration.isPressed ? 0.82 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}

struct KoinoCardModifier: ViewModifier {
    let backgroundColor: Color
    
    init(backgroundColor: Color = KoinoColor.surface){
        self.backgroundColor = backgroundColor
    }
    func body(content: Content) -> some View {
        content
            .padding(KoinoSpacing.md)
            .background(KoinoColor.surface)
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .stroke(KoinoColor.outlineVariant, lineWidth: 1)
            }
            .shadow(color: KoinoColor.onBackground.opacity(0.04), radius: 6, y: 2)
    }
}

extension View {
    func koinoCard(backgroundColor: Color = KoinoColor.surface) -> some View {
        modifier(KoinoCardModifier(backgroundColor: backgroundColor))
    }
}
