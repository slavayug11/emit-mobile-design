// Чип статуса (Figma: Chip · Application status 579:25528). 29 по высоте, поля 7/12, Onest Medium 12.
// Тон по слову статуса; неизвестное слово получает muted. Таблица тонов — references/components.md, раздел 7,
// статусы MVP рассрочки — references/bnpl-mvp.md. Нужен EmitTheme.swift.
import SwiftUI

enum EmitStatusTone { case sun, mint, rose, surface, error, muted }

enum EmitStatus {
    static let tones: [String: EmitStatusTone] = [
        "На рассмотрении": .sun, "Ожидает выдачи": .sun, "Запрошен резерв": .sun, "Заявка в банках": .sun,
        "Взнос оплачен": .sun, "Кредит перечислен": .sun, "Авто закреплено": .sun, "Регистрация и номера": .sun,
        "Одобрена": .mint, "Активна": .mint, "Выдан": .mint, "Кредит одобрен": .mint, "Выдано": .mint, "Кредит активен": .mint,
        "Нужны другие условия": .rose, "Ожидает подписания": .rose, "Ожидает оплаты": .rose, "Ждёт взноса": .rose,
        "Ждёт выдачи товара": .rose, "Нет в наличии": .rose, "Предложения банков": .rose, "Договоры подписаны": .rose,
        "Готово к выдаче": .rose,
        "Просрочка": .error, "Отклонена": .error, "Передана на взыскание": .error,
        "Закрыта": .muted, "Отменена": .muted, "Не рассмотрена": .muted, "Истекла": .muted, "Возвращён": .muted,
        "Закрыта возвратом": .muted, "Кредит закрыт": .muted,
        // MVP рассрочки в магазине, как в кадрах 30.11.2026 (часть расходится с библиотекой, см. bnpl-mvp.md)
        "Ждёт получения": .sun, "Оформлен": .sun, "Истёк": .muted, "Отменён": .surface,
    ]

    static func tone(for title: String) -> EmitStatusTone {
        if title.hasPrefix("Просрочка") { return .rose } // MV-43: «Просрочка 3 дня» нарисована розовой
        return tones[title] ?? .muted
    }
}

struct EmitStatusChip: View {
    let title: String
    var tone: EmitStatusTone? = nil

    var body: some View {
        let t = tone ?? EmitStatus.tone(for: title)
        Text(title)
            .font(.custom("Onest-Medium", size: 12, relativeTo: .caption))
            .lineLimit(1)
            .padding(.vertical, 7)
            .padding(.horizontal, 12)
            .foregroundStyle(textColor(t))
            .background(fill(t), in: Capsule())
            .overlay { if isOutlined(t) { Capsule().strokeBorder(EmitColor.line, lineWidth: 1) } }
            .accessibilityLabel("Статус: \(title)")
    }

    private func isOutlined(_ t: EmitStatusTone) -> Bool { t == .error || t == .muted }

    private func fill(_ t: EmitStatusTone) -> Color {
        switch t {
        case .sun: return EmitColor.sun
        case .mint: return EmitColor.mint
        case .rose: return EmitColor.rose
        case .surface: return EmitColor.surface
        case .error, .muted: return .clear
        }
    }

    private func textColor(_ t: EmitStatusTone) -> Color {
        switch t {
        case .error: return EmitColor.error
        case .muted: return EmitColor.text2
        default: return EmitColor.ink
        }
    }
}
