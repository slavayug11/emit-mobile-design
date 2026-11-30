// Кнопка Emit (Figma: Button 286:168). Пилюля L 52 или M 44, подпись SemiBold 16 или 14.
// Неактивная: заливка line, подпись text-2-tint, без прозрачности. Нужен EmitTheme.swift.
import SwiftUI

enum EmitButtonKind { case black, white, sun, mint }

struct EmitButtonStyle: ButtonStyle {
    var kind: EmitButtonKind = .black
    var large = true
    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.custom("Onest-SemiBold", size: large ? 16 : 14, relativeTo: .body))
            .multilineTextAlignment(.center)
            .padding(.horizontal, 20)
            .padding(.vertical, 8)
            .frame(maxWidth: .infinity, minHeight: large ? EmitSize.sizeButton : EmitSize.sizeTapSm)
            .foregroundStyle(isEnabled ? foreground : EmitColor.text2Tint)
            .background(isEnabled ? background : EmitColor.line, in: Capsule())
            .contentShape(Capsule())
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .animation(.easeOut(duration: 0.12), value: configuration.isPressed)
    }

    private var background: Color {
        switch kind {
        case .black: return EmitColor.ink
        case .white: return EmitColor.surface
        case .sun: return EmitColor.sun
        case .mint: return EmitColor.mint
        }
    }

    private var foreground: Color { kind == .black ? EmitColor.onInk : EmitColor.ink }
}

extension ButtonStyle where Self == EmitButtonStyle {
    static func emit(_ kind: EmitButtonKind = .black, large: Bool = true) -> EmitButtonStyle {
        EmitButtonStyle(kind: kind, large: large)
    }
}

/// Нижний блок с главной кнопкой (Figma: CTA dock 324:295). Кладите через .safeAreaInset(edge: .bottom).
struct EmitCTADock<Label: View>: View {
    let caption: String?
    let action: () -> Void
    @ViewBuilder let label: () -> Label

    var body: some View {
        VStack(spacing: 10) {
            Button(action: action, label: label).buttonStyle(.emit())
            if let caption {
                Text(caption)
                    .font(.custom("Onest-Regular", size: 12, relativeTo: .caption))
                    .foregroundStyle(EmitColor.text2)
                    .multilineTextAlignment(.center)
            }
        }
        .padding(.horizontal, EmitSize.spaceLg)
        .padding(.top, EmitSize.spaceMd)
        .padding(.bottom, EmitSize.spaceSm)
        .background(EmitColor.bg)
    }
}
