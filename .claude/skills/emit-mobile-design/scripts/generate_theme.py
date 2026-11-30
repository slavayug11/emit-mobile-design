#!/usr/bin/env python3
"""Генерирует файлы темы Emit из assets/design-tokens.json.

Запуск из корня скилла:
    python3 scripts/generate_theme.py            # все три платформы
    python3 scripts/generate_theme.py swift      # только SwiftUI

Пишет в assets/theme/:
    EmitTheme.swift   SwiftUI: EmitColor, EmitSize, EmitFont (светлая и тёмная тема через UIColor traits)
    emit-theme.ts     React Native / Expo: lightColors, darkColors, size, radius, space, typography
    emit_theme.dart   Flutter: EmitColors.light / .dark, EmitSize, EmitText

Источник истины — design-tokens.json (выгрузка переменных Figma). Файлы темы руками не правьте:
при изменении токенов замените JSON и запустите скрипт заново.
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TOKENS = ROOT / "assets" / "design-tokens.json"
OUT = ROOT / "assets" / "theme"

WEIGHTS_DART = {400: "FontWeight.w400", 500: "FontWeight.w500", 600: "FontWeight.w600", 700: "FontWeight.w700"}
ONEST_FACE = {400: "Onest-Regular", 500: "Onest-Medium", 600: "Onest-SemiBold", 700: "Onest-Bold"}


def camel(name: str) -> str:
    parts = re.split(r"[-/ ]", name)
    return parts[0] + "".join(p[:1].upper() + p[1:] for p in parts[1:])


def px(value: str) -> float:
    return float(str(value).replace("px", ""))


def num(v: float) -> str:
    return str(int(v)) if float(v).is_integer() else str(round(v, 2))


def load():
    data = json.loads(TOKENS.read_text(encoding="utf-8"))
    colors = []
    for key, tok in data["color"].items():
        if key.startswith("$"):
            continue
        if "$value" in tok:
            modes = tok["$extensions"]["emit.modes"]
            colors.append((key, modes["light"], modes["dark"], tok.get("$description", "")))
        else:  # группа color.card
            for sub, t in tok.items():
                if sub.startswith("$"):
                    continue
                modes = t["$extensions"]["emit.modes"]
                colors.append((f"card-{sub}", modes["light"], modes["dark"], t.get("$description", "")))
    groups = {g: {k: px(v["$value"]) for k, v in data[g].items() if not k.startswith("$")} for g in ("radius", "space", "size")}
    typo = {}
    for k, v in data["typography"].items():
        if k.startswith("$"):
            continue
        val = v["$value"]
        typo[k] = {
            "weight": int(val["fontWeight"]),
            "size": px(val["fontSize"]),
            "line": px(val["lineHeight"]),
            "track": px(val["letterSpacing"]),
            "desc": v.get("$description", ""),
        }
    return colors, groups, typo


def hex_rgb(h: str) -> str:
    return h.lstrip("#").upper()


def swift(colors, groups, typo) -> str:
    lines = [
        "// Сгенерировано scripts/generate_theme.py из design-tokens.json. Не править руками.",
        "import SwiftUI",
        "import UIKit",
        "",
        "private extension UIColor {",
        "    convenience init(hex: UInt32) {",
        "        self.init(red: CGFloat((hex >> 16) & 0xFF) / 255, green: CGFloat((hex >> 8) & 0xFF) / 255,",
        "                  blue: CGFloat(hex & 0xFF) / 255, alpha: 1)",
        "    }",
        "    static func emit(light: UInt32, dark: UInt32) -> UIColor {",
        "        UIColor { $0.userInterfaceStyle == .dark ? UIColor(hex: dark) : UIColor(hex: light) }",
        "    }",
        "}",
        "",
        "/// Цвета Emit. Светлое и тёмное значение подобраны вручную, не инвертировать.",
        "enum EmitColor {",
    ]
    for name, light, dark, desc in colors:
        lines.append(f"    /// {desc}")
        lines.append(f"    static let {camel(name)} = Color(uiColor: .emit(light: 0x{hex_rgb(light)}, dark: 0x{hex_rgb(dark)}))")
    lines += ["}", "", "/// Размеры в pt.", "enum EmitSize {"]
    for g, items in groups.items():
        for k, v in items.items():
            lines.append(f"    static let {camel(g + '-' + k)}: CGFloat = {num(v)}")
    lines += [
        "}",
        "",
        "/// Роли текста Onest. Масштабируются с Dynamic Type через relativeTo.",
        "/// Шрифт Onest нужно добавить в проект (Info.plist → UIAppFonts).",
        "struct EmitTextStyle {",
        "    let font: Font",
        "    let lineSpacing: CGFloat",
        "    let tracking: CGFloat",
        "}",
        "",
        "enum EmitFont {",
    ]
    rel = {"display": ".largeTitle", "number": ".title", "title": ".title2", "h2": ".title3", "body": ".body",
           "body-value": ".subheadline", "body-regular": ".subheadline", "caption": ".caption", "caption-min": ".caption2"}
    for k, t in typo.items():
        spacing = max(t["line"] - t["size"] * 1.2, 0)
        lines.append(f"    /// {t['desc']}")
        lines.append(
            f"    static let {camel(k)} = EmitTextStyle(font: .custom(\"{ONEST_FACE[t['weight']]}\", size: {num(t['size'])}, relativeTo: {rel.get(k, '.body')}),"
            f" lineSpacing: {num(round(spacing, 1))}, tracking: {num(t['track'])})"
        )
    lines += [
        "}",
        "",
        "extension View {",
        "    /// Применяет роль текста: .emitText(EmitFont.body)",
        "    func emitText(_ style: EmitTextStyle) -> some View {",
        "        font(style.font).lineSpacing(style.lineSpacing).tracking(style.tracking)",
        "    }",
        "}",
        "",
    ]
    return "\n".join(lines)


def ts(colors, groups, typo) -> str:
    lines = ["// Сгенерировано scripts/generate_theme.py из design-tokens.json. Не править руками.", ""]
    lines.append("export const lightColors = {")
    lines += [f"  {camel(n)}: '{l}', // {d}" for n, l, dk, d in colors]
    lines.append("} as const;\n")
    lines.append("export const darkColors: Record<keyof typeof lightColors, string> = {")
    lines += [f"  {camel(n)}: '{dk}'," for n, l, dk, d in colors]
    lines.append("};\n")
    lines.append("export type EmitColors = typeof darkColors;\n")
    for g, items in groups.items():
        lines.append(f"export const {g} = {{")
        lines += [f"  {camel(k) if not k[0].isdigit() else repr(k)}: {num(v)}," for k, v in items.items()]
        lines.append("} as const;\n")
    lines.append("/** Роли текста Onest. fontFamily — имя файла шрифта, подключённого через expo-font. */")
    lines.append("export const typography = {")
    for k, t in typo.items():
        lines.append(
            f"  {camel(k)}: {{ fontFamily: '{ONEST_FACE[t['weight']]}', fontSize: {num(t['size'])}, lineHeight: {num(t['line'])}, letterSpacing: {num(t['track'])} }}, // {t['desc']}"
        )
    lines.append("} as const;\n")
    return "\n".join(lines)


def dart(colors, groups, typo) -> str:
    lines = [
        "// Сгенерировано scripts/generate_theme.py из design-tokens.json. Не править руками.",
        "import 'package:flutter/widgets.dart';",
        "",
        "class EmitColors {",
        "  const EmitColors({" + ", ".join(f"required this.{camel(n)}" for n, *_ in colors) + "});",
    ]
    lines += [f"  final Color {camel(n)}; // {d}" for n, l, dk, d in colors]
    for mode, idx in (("light", 1), ("dark", 2)):
        lines.append(f"  static const {mode} = EmitColors(")
        lines += [f"    {camel(c[0])}: Color(0xFF{hex_rgb(c[idx])})," for c in colors]
        lines.append("  );")
    lines += ["}", "", "class EmitSize {"]
    for g, items in groups.items():
        for k, v in items.items():
            lines.append(f"  static const double {camel(g + '-' + k)} = {num(v)};")
    lines += ["}", "", "class EmitText {"]
    for k, t in typo.items():
        lines.append(
            f"  static const {camel(k)} = TextStyle(fontFamily: 'Onest', fontWeight: {WEIGHTS_DART[t['weight']]}, fontSize: {num(t['size'])}, height: {round(t['line'] / t['size'], 3)}, letterSpacing: {num(t['track'])}); // {t['desc']}"
        )
    lines += ["}", ""]
    return "\n".join(lines)


def main():
    targets = sys.argv[1:] or ["swift", "ts", "dart"]
    colors, groups, typo = load()
    OUT.mkdir(parents=True, exist_ok=True)
    files = {"swift": ("EmitTheme.swift", swift), "ts": ("emit-theme.ts", ts), "dart": ("emit_theme.dart", dart)}
    for t in targets:
        name, fn = files[t]
        (OUT / name).write_text(fn(colors, groups, typo), encoding="utf-8")
        print(f"assets/theme/{name}: {len(colors)} цветов, {sum(len(v) for v in groups.values())} размеров, {len(typo)} ролей текста")


if __name__ == "__main__":
    main()
