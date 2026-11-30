// Сгенерировано scripts/generate_theme.py из design-tokens.json. Не править руками.
import SwiftUI
import UIKit

private extension UIColor {
    convenience init(hex: UInt32) {
        self.init(red: CGFloat((hex >> 16) & 0xFF) / 255, green: CGFloat((hex >> 8) & 0xFF) / 255,
                  blue: CGFloat(hex & 0xFF) / 255, alpha: 1)
    }
    static func emit(light: UInt32, dark: UInt32) -> UIColor {
        UIColor { $0.userInterfaceStyle == .dark ? UIColor(hex: dark) : UIColor(hex: light) }
    }
}

/// Цвета Emit. Светлое и тёмное значение подобраны вручную, не инвертировать.
enum EmitColor {
    /// фон экрана
    static let bg = Color(uiColor: .emit(light: 0xF4F3EE, dark: 0x171716))
    /// белые карточки
    static let surface = Color(uiColor: .emit(light: 0xFFFFFF, dark: 0x262522))
    /// структура: кнопки, текст, активный таб
    static let ink = Color(uiColor: .emit(light: 0x141414, dark: 0xF4F3EE))
    /// вторичный текст
    static let text2 = Color(uiColor: .emit(light: 0x6F6E6A, dark: 0xA9A79F))
    /// текст и иконки на чёрном
    static let onInk = Color(uiColor: .emit(light: 0xFFFFFF, dark: 0x141414))
    /// Emit и деньги пользователя
    static let sun = Color(uiColor: .emit(light: 0xFFCB3D, dark: 0x6E5200))
    /// UzAvto
    static let mint = Color(uiColor: .emit(light: 0xA8E8CF, dark: 0x1E5A47))
    /// покупки в рассрочку
    static let rose = Color(uiColor: .emit(light: 0xF7B7D2, dark: 0x6A2E48))
    /// успех, только текст и точка
    static let success = Color(uiColor: .emit(light: 0x166534, dark: 0x5ED08F))
    /// ожидание, не жёлтый
    static let warning = Color(uiColor: .emit(light: 0x9A5B00, dark: 0xF0B54A))
    /// ошибка
    static let error = Color(uiColor: .emit(light: 0xB91C1C, dark: 0xFF8078))
    /// входящие суммы
    static let incoming = Color(uiColor: .emit(light: 0x0E6B4E, dark: 0x62D6A8))
    /// разделители и пунктир
    static let line = Color(uiColor: .emit(light: 0xE6E3DA, dark: 0x403F39))
    /// обводка и бейдж HUMO
    static let cardHumo = Color(uiColor: .emit(light: 0x0D7D7F, dark: 0x0B7375))
    /// обводка и бейдж UZCARD; одинаково в обеих темах намеренно
    static let cardUzcard = Color(uiColor: .emit(light: 0x1E5EFF, dark: 0x1E5EFF))
    /// обводка и бейдж Visa
    static let cardVisa = Color(uiColor: .emit(light: 0x1A1F71, dark: 0x444CC4))
    /// вторичный текст на цветных поверхностях (sun, mint, rose, line), контраст ≥ 5:1
    static let text2Tint = Color(uiColor: .emit(light: 0x4F4E49, dark: 0xDDD8CB))
    /// успех на поверхностях ink (чёрных в Light)
    static let successOnInk = Color(uiColor: .emit(light: 0x7FD9A6, dark: 0x166534))
    /// ожидание на поверхностях ink (чёрных в Light)
    static let warningOnInk = Color(uiColor: .emit(light: 0xF2C66D, dark: 0x9A5B00))
    /// ошибка на поверхностях ink (чёрных в Light)
    static let errorOnInk = Color(uiColor: .emit(light: 0xFF9A93, dark: 0xB91C1C))
    /// текст и иконки на заливках карт (card/humo, card/uzcard, card/visa), белый в обеих темах
    static let onBrand = Color(uiColor: .emit(light: 0xFFFFFF, dark: 0xFFFFFF))
}

/// Размеры в pt.
enum EmitSize {
    static let radiusTile: CGFloat = 28
    static let radiusCard: CGFloat = 24
    static let radiusField: CGFloat = 20
    static let radiusPill: CGFloat = 999
    static let spaceXs: CGFloat = 4
    static let spaceSm: CGFloat = 8
    static let spaceMd: CGFloat = 12
    static let spaceLg: CGFloat = 16
    static let spaceXl: CGFloat = 20
    static let space2xl: CGFloat = 24
    static let sizeTapSm: CGFloat = 44
    static let sizeTapMd: CGFloat = 48
    static let sizeTapLg: CGFloat = 52
    static let sizeButton: CGFloat = 52
}

/// Роли текста Onest. Масштабируются с Dynamic Type через relativeTo.
/// Шрифт Onest нужно добавить в проект (Info.plist → UIAppFonts).
struct EmitTextStyle {
    let font: Font
    let lineSpacing: CGFloat
    let tracking: CGFloat
}

enum EmitFont {
    /// баланс на главной, крупные суммы в героях и полях суммы
    static let display = EmitTextStyle(font: .custom("Onest-Bold", size: 36, relativeTo: .largeTitle), lineSpacing: 0, tracking: -1.08)
    /// число на плитке бенто
    static let number = EmitTextStyle(font: .custom("Onest-Bold", size: 30, relativeTo: .title), lineSpacing: 2, tracking: -0.9)
    /// заголовок шторки и экранов статуса
    static let title = EmitTextStyle(font: .custom("Onest-Bold", size: 22, relativeTo: .title2), lineSpacing: 1.6, tracking: -0.44)
    /// заголовок плитки, шапки экрана, шторки
    static let h2 = EmitTextStyle(font: .custom("Onest-SemiBold", size: 20, relativeTo: .title3), lineSpacing: 2, tracking: -0.2)
    /// заголовки строк: операции, настройки, контакты
    static let body = EmitTextStyle(font: .custom("Onest-SemiBold", size: 15, relativeTo: .body), lineSpacing: 1, tracking: 0)
    /// значения KV-строк, суммы в списках
    static let bodyValue = EmitTextStyle(font: .custom("Onest-SemiBold", size: 14, relativeTo: .subheadline), lineSpacing: 1.2, tracking: -0.14)
    /// подписи KV, описания в баннерах
    static let bodyRegular = EmitTextStyle(font: .custom("Onest-Regular", size: 14, relativeTo: .subheadline), lineSpacing: 3.2, tracking: 0)
    /// подзаголовки строк, подсказки полей, подписи доков
    static let caption = EmitTextStyle(font: .custom("Onest-Regular", size: 12, relativeTo: .caption), lineSpacing: 1.6, tracking: 0)
    /// подписи иконок услуг и партнёров, минимальный размер в продукте
    static let captionMin = EmitTextStyle(font: .custom("Onest-Medium", size: 11, relativeTo: .caption2), lineSpacing: 0.8, tracking: 0)
}

extension View {
    /// Применяет роль текста: .emitText(EmitFont.body)
    func emitText(_ style: EmitTextStyle) -> some View {
        font(style.font).lineSpacing(style.lineSpacing).tracking(style.tracking)
    }
}
