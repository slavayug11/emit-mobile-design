# React Native / Expo

## Подключение

1. Скопируйте `assets/theme/emit-theme.ts` в проект (`src/theme/`).
2. Шрифт Onest через `expo-font`: ключи `Onest-Regular`, `Onest-Medium`, `Onest-SemiBold`, `Onest-Bold` должны совпадать с `fontFamily` в теме. Пакет `@expo-google-fonts/onest` даёт файлы с другими ключами: либо переименуйте при загрузке, либо поменяйте имена в теме.
3. Иконки: `assets/icons/*.svg` через `react-native-svg` и `react-native-svg-transformer`; штрих `currentColor`, цвет задаётся пропом `color`.
4. Тема по системе: `useColorScheme()` → `lightColors` или `darkColors`. Своего переключателя темы в приложении нет.

Хук `useEmitColors` лежит готовым в `assets/components/react-native/useEmitColors.ts`.

## Роли текста

`typography.*` — готовые стили. Масштаб с системным размером текста оставляйте включённым (`allowFontScaling` по умолчанию); для таб-бара и статус-бара `allowFontScaling={false}`. Поведение раскладки при крупном тексте — `references/tokens.md`, раздел Dynamic Type.

## Готовые компоненты

Скопируйте из `assets/components/react-native/` рядом с `emit-theme.ts`:

- `useEmitColors.ts` — цвета текущей темы.
- `EmitButton.tsx` — кнопка Black, White, Sun, Mint; L и M; неактивная `line` + `text2Tint`, без `opacity`.
- `EmitStatusChip.tsx` — чип статуса с тоном по слову, включая статусы MVP; `statusTone()` отдельно.
- `formatUzs.ts` — суммы и маски карт с неразрывными пробелами.

```tsx
<EmitButton label="Оформить в рассрочку" onPress={submit} />
<EmitStatusChip title="Ждёт получения" />
<Text style={[typography.bodyValue, { color: c.ink }]}>{formatUzs(17112000)}</Text>
```

## Нижние доки

CTA dock и Keypad dock — абсолютно у низа экрана, контент прокручивается под ними (`contentContainerStyle.paddingBottom` = высота дока). Отступ дока снизу 34. Используйте `react-native-safe-area-context`, но таб-бар Emit ставится от физического низа окна: нижний край 22.
