# SwiftUI

## Подключение

1. Скопируйте `assets/theme/EmitTheme.swift` в проект. Цвета переключаются с темой системы сами (UIColor с traits).
2. Шрифт Onest: файлы Regular, Medium, SemiBold, Bold в бандл, имена в `Info.plist` → `UIAppFonts`. PostScript-имена в теме: `Onest-Regular`, `Onest-Medium`, `Onest-SemiBold`, `Onest-Bold` — сверьте с файлами шрифта. Лицензия и файлы шрифта в макете не записаны: уточните у владельца.
3. Иконки: `assets/icons/*.svg` в Asset Catalog как векторные, Render As: Template Image, Preserve Vector Data. Цвет задаётся `foregroundStyle`.
4. Тему внутри приложения не переключайте: светлая или тёмная берётся из системы.

## Роли текста и Dynamic Type

`EmitFont.*` создан через `.custom(_:size:relativeTo:)`, поэтому масштабируется с Dynamic Type. Привязка ролей к стилям iOS (`relativeTo`) в макете не утверждена: в теме стоит разумное предложение, его можно менять. Таб-бар и статус-бар не масштабируются. Поведение раскладки при AX — в `references/tokens.md`, раздел Dynamic Type.

```swift
Text("Заголовок строки").emitText(EmitFont.body).foregroundStyle(EmitColor.ink)
```

## Готовые компоненты

Скопируйте из `assets/components/swiftui/`:

- `EmitButton.swift` — `EmitButtonStyle` (Black, White, Sun, Mint; L и M; неактивная `line` + `text2Tint`) и `EmitCTADock` для нижнего блока.
- `EmitStatusChip.swift` — чип статуса с тоном по слову статуса, включая статусы MVP.
- `EmitFormat.swift` — суммы `12 501 842 UZS` и маски карт с неразрывными пробелами.

```swift
Button("Оформить в рассрочку") { submit() }.buttonStyle(.emit())
EmitStatusChip(title: "Ждёт получения")
Text(EmitFormat.amount(17_112_000)).emitText(EmitFont.bodyValue)
```

Неактивная кнопка — через `.disabled(true)`: стиль сам ставит `line` и `text2Tint`, без `opacity`.

## Нижние доки и таб-бар

- CTA dock: `safeAreaInset(edge: .bottom)` с фоном `bg`, поля 12/16 и 34 снизу от края окна, кнопка L на всю ширину, подпись 12 `text2`.
- Таб-бар Emit — своя плавающая пилюля 64 pt, нижний край 22 pt от низа окна (не от safe area); прокрутка с нижним отступом 100 pt. Системный `TabView` даст другой вид: оборачивайте его или делайте свою панель.
- Шторка: `.sheet` с `presentationCornerRadius(28)`, `presentationDragIndicator(.visible)`; затемнение системное.

## Превью

Делайте превью в обеих темах и на крупном тексте:

```swift
#Preview("Dark, AX") { ContentView().preferredColorScheme(.dark).dynamicTypeSize(.accessibility3) }
```
