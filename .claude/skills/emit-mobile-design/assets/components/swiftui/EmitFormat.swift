// Форматирование сумм и масок Emit: разряды и «UZS» через неразрывный пробел, минус U+2212, без десятичных.
import Foundation

enum EmitFormat {
    private static let nbsp = "\u{00A0}"

    static func amount(_ value: Int, showPlus: Bool = false) -> String {
        let f = NumberFormatter()
        f.numberStyle = .decimal
        f.groupingSeparator = nbsp
        f.usesGroupingSeparator = true
        f.maximumFractionDigits = 0
        let body = f.string(from: NSNumber(value: abs(value))) ?? String(abs(value))
        let sign = value < 0 ? "\u{2212}" : (showPlus && value > 0 ? "+" : "")
        return sign + body + nbsp + "UZS"
    }

    /// «HUMO •• 4521»
    static func card(brand: String, last4: String) -> String { brand + nbsp + "••" + nbsp + last4 }
}
