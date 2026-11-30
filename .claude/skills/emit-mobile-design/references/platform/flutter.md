# Flutter

## Подключение

1. Скопируйте `assets/theme/emit_theme.dart` в `lib/theme/`.
2. Шрифт Onest в `pubspec.yaml` под семейством `Onest` с весами 400, 500, 600, 700. Пакет `google_fonts` тоже подходит, тогда замените `fontFamily: 'Onest'` в теме на `GoogleFonts.onest().fontFamily`.
3. Иконки: `assets/icons/*.svg` через `flutter_svg`, цвет `colorFilter: ColorFilter.mode(color, BlendMode.srcIn)`.
4. Тема по системе: `MediaQuery.platformBrightnessOf(context)` → `EmitColors.light` или `EmitColors.dark`. Удобно положить `EmitColors` в `ThemeExtension`.

```dart
class EmitTheme extends ThemeExtension<EmitTheme> {
  const EmitTheme(this.colors);
  final EmitColors colors;
  @override
  EmitTheme copyWith({EmitColors? colors}) => EmitTheme(colors ?? this.colors);
  @override
  EmitTheme lerp(EmitTheme? other, double t) => other ?? this;
}

ThemeData emitThemeData(Brightness b) {
  final c = b == Brightness.dark ? EmitColors.dark : EmitColors.light;
  return ThemeData(
    brightness: b,
    scaffoldBackgroundColor: c.bg,
    fontFamily: 'Onest',
    extensions: [EmitTheme(c)],
  );
}
```

## Правила

- Роли текста — `EmitText.*`; масштаб `MediaQuery.textScaler` не отключайте, кроме таб-бара.
- Кнопка: `FilledButton` со `StadiumBorder`, `minimumSize` высотой 52 (L) или 44 (M), неактивная — фон `line`, текст `text2Tint`, без прозрачности.
- Чип статуса: высота 29, отступы 7/12, `StadiumBorder`, тоны error и muted с обводкой `line` 1 и без заливки.
- Тени не используются: `elevation: 0` везде.
