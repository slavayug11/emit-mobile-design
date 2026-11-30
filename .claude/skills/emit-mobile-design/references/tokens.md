# Токены дизайна Emit · как читать

> В скилле: JSON лежит в `assets/design-tokens.json`, готовые файлы темы в `assets/theme/`. Значения сверены с живыми переменными Figma 28.11.2026, расхождений нет.

26 ноября 2026. Файл Figma «Mobile-UX», ключ `K8BEXXN0ovbAqCXMGfdBL1`. Файл токенов: `assets/design-tokens.json`.

## Что лежит в файле

`design-tokens.json` в формате W3C Design Tokens, как его читает Style Dictionary 4: у каждого токена есть `$type` и `$value`. Отступление от W3C: `lineHeight` в `typography` записан в px (pt iOS), а не множителем от размера шрифта; Style Dictionary 4 это читает, строгий валидатор W3C отклонит. Внутри 21 цвет, 4 радиуса, 6 отступов, 4 размера и 9 ролей текста.

- Источник цветов и размеров: переменные Figma, коллекции «Emit · Цвет» (`VariableCollectionId:285:2`) и «Emit · Размер» (`VariableCollectionId:285:3`). Источник ролей текста: таблица «Типографика · Onest» (`437:462`) и блок «Dynamic Type» (`464:57`) на доске [«1 · Токены»](https://www.figma.com/design/K8BEXXN0ovbAqCXMGfdBL1/Mobile-UX?node-id=437-2).
- Единицы: 1 px макета равен 1 pt iOS. В JSON размеры записаны строкой с `px`, в коде это pt.
- Цвет: строка `#RRGGBB` в верхнем регистре. Все цвета непрозрачные.
- У каждого токена в `$extensions`: `emit.figma` (имя и id переменной Figma, области применения), `emit.swift` (имя для Swift). Имена `EmitColor.*` и `EmitSize.*` записаны в самих переменных Figma как code syntax iOS. Имена `EmitFont.*` у ролей текста в файле не записаны: это предложение по той же схеме.
- Группы: `color` (с подгруппой `color.card`), `radius`, `space`, `size`, `typography`.

## Режимы тем

- У цветов два режима: Light (`285:0`) и Dark (`482:0`). `$value` цвета это значение светлой темы. Оба значения лежат в `$extensions["emit.modes"]`: `light` и `dark`.
- Правило: тёмные значения брать из режима Dark. Не затемнять и не инвертировать цвета автоматически: у многих токенов тёмное значение подобрано отдельно (например, `color/sun` в Dark это `#6E5200`).
- В iOS удобно завести каждый цвет как Color Set в каталоге ассетов с вариантами Any и Dark или как `UIColor { traits in … }` по `userInterfaceStyle`.
- У размеров один режим Base: от темы они не зависят.
- `color/card/uzcard` и `color/on-brand` одинаковы в обеих темах намеренно, так записано на доске токенов.
- Карточка камеры и Dynamic Island внутри тёмных кадров не переключаются с темой: в Figma у этих слоёв или их родителя явно задан режим Light коллекции «Emit · Цвет». В коде они выглядят одинаково в обеих темах.
- Слои Scrim и Dim в тёмных кадрах тоже затемняют экран: почти чёрная заливка при прозрачности слоя 40 %. Часть этих слоёв залита `color/ink` с явным режимом Light (`#141414`), остальные `color/bg` в режиме Dark (`#171716`). В коде затемнение не осветлять в тёмной теме.

## Цвета

| Токен | Имя в Figma | Имя в Swift | Светлое | Тёмное | Где |
|---|---|---|---|---|---|
| `color.bg` | `color/bg` | `EmitColor.bg` | `#F4F3EE` | `#171716` | фон экрана |
| `color.surface` | `color/surface` | `EmitColor.surface` | `#FFFFFF` | `#262522` | белые карточки |
| `color.ink` | `color/ink` | `EmitColor.ink` | `#141414` | `#F4F3EE` | структура: кнопки, текст, активный таб |
| `color.text-2` | `color/text-2` | `EmitColor.text2` | `#6F6E6A` | `#A9A79F` | вторичный текст |
| `color.on-ink` | `color/on-ink` | `EmitColor.onInk` | `#FFFFFF` | `#141414` | текст и иконки на чёрном |
| `color.sun` | `color/sun` | `EmitColor.sun` | `#FFCB3D` | `#6E5200` | Emit и деньги пользователя |
| `color.mint` | `color/mint` | `EmitColor.mint` | `#A8E8CF` | `#1E5A47` | UzAvto |
| `color.rose` | `color/rose` | `EmitColor.rose` | `#F7B7D2` | `#6A2E48` | покупки в рассрочку |
| `color.success` | `color/success` | `EmitColor.success` | `#166534` | `#5ED08F` | успех, только текст и точка |
| `color.warning` | `color/warning` | `EmitColor.warning` | `#9A5B00` | `#F0B54A` | ожидание, не жёлтый |
| `color.error` | `color/error` | `EmitColor.error` | `#B91C1C` | `#FF8078` | ошибка |
| `color.incoming` | `color/incoming` | `EmitColor.incoming` | `#0E6B4E` | `#62D6A8` | входящие суммы |
| `color.line` | `color/line` | `EmitColor.line` | `#E6E3DA` | `#403F39` | разделители и пунктир |
| `color.card.humo` | `color/card/humo` | `EmitColor.cardHumo` | `#0D7D7F` | `#0B7375` | обводка и бейдж HUMO |
| `color.card.uzcard` | `color/card/uzcard` | `EmitColor.cardUzcard` | `#1E5EFF` | `#1E5EFF` | обводка и бейдж UZCARD; одинаково в обеих темах намеренно |
| `color.card.visa` | `color/card/visa` | `EmitColor.cardVisa` | `#1A1F71` | `#444CC4` | обводка и бейдж Visa |
| `color.text-2-tint` | `color/text-2-tint` | `EmitColor.text2Tint` | `#4F4E49` | `#DDD8CB` | вторичный текст на цветных поверхностях (sun, mint, rose, line), контраст ≥ 5:1 |
| `color.success-on-ink` | `color/success-on-ink` | `EmitColor.successOnInk` | `#7FD9A6` | `#166534` | успех на поверхностях ink (чёрных в Light) |
| `color.warning-on-ink` | `color/warning-on-ink` | `EmitColor.warningOnInk` | `#F2C66D` | `#9A5B00` | ожидание на поверхностях ink (чёрных в Light) |
| `color.error-on-ink` | `color/error-on-ink` | `EmitColor.errorOnInk` | `#FF9A93` | `#B91C1C` | ошибка на поверхностях ink (чёрных в Light) |
| `color.on-brand` | `color/on-brand` | `EmitColor.onBrand` | `#FFFFFF` | `#FFFFFF` | текст и иконки на заливках карт (card/humo, card/uzcard, card/visa), белый в обеих темах |

Правила цвета с доски токенов: статус никогда не передаётся одним цветом, рядом всегда слово или иконка; `warning` коричневый, не жёлтый, чтобы не спорить с брендовым `sun`; `incoming` только для входящих сумм; обводки карт в цвете платёжной системы; `on-ink` для текста и иконок на чёрных поверхностях. Неактивная кнопка: заливка `color/line`, подпись `color/text-2-tint`, без прозрачности.

## Радиусы

| Токен | Имя в Figma | Имя в Swift | Значение, pt | Где |
|---|---|---|---|---|
| `radius.tile` | `radius/tile` | `EmitSize.radiusTile` | 28 | плитки бенто |
| `radius.card` | `radius/card` | `EmitSize.radiusCard` | 24 | карточки, строки в карточках, шторки 28 сверху |
| `radius.field` | `radius/field` | `EmitSize.radiusField` | 20 | поля ввода, баннеры, предупреждения |
| `radius.pill` | `radius/pill` | `EmitSize.radiusPill` | 999 | кнопки, чипы, таб-бар, сегменты |

`radius/pill` = 999 означает полное скругление: в коде радиус равен половине высоты (или `Capsule`).

## Отступы

| Токен | Имя в Figma | Имя в Swift | Значение, pt | Где |
|---|---|---|---|---|
| `space.xs` | `space/xs` | `EmitSize.spaceXs` | 4 | между строками текста в ячейке |
| `space.sm` | `space/sm` | `EmitSize.spaceSm` | 8 | между клавишами, ячейками кода |
| `space.md` | `space/md` | `EmitSize.spaceMd` | 12 | иконка и текст в строке |
| `space.lg` | `space/lg` | `EmitSize.spaceLg` | 16 | поля экрана по бокам, между карточками |
| `space.xl` | `space/xl` | `EmitSize.spaceXl` | 20 | внутренний отступ крупных карточек |
| `space.2xl` | `space/2xl` | `EmitSize.space2xl` | 24 | между блоками экрана |

## Размеры

| Токен | Имя в Figma | Имя в Swift | Значение, pt | Где |
|---|---|---|---|---|
| `size.tap-sm` | `size/tap-sm` | `EmitSize.sizeTapSm` | 44 | Icon circle 44, кнопка «назад», минимальная цель |
| `size.tap-md` | `size/tap-md` | `EmitSize.sizeTapMd` | 48 | Icon circle 48, аватар шапки |
| `size.tap-lg` | `size/tap-lg` | `EmitSize.sizeTapLg` | 52 | Icon circle 52, пункт услуг |
| `size.button` | `size/button` | `EmitSize.sizeButton` | 52 | высота Button L |

Кнопки в библиотеке (набор Button `286:168`): Size=L высотой 52, Size=M высотой 44, у всех радиус `radius/pill`. Высота Button L равна `size/button` по значению, но к переменной не привязана. Для M отдельной переменной нет: 44 совпадает с `size/tap-sm`, минимальной целью касания.

## Роли текста

Текстовых стилей Figma в файле нет. Роль текста определяется по размеру и начертанию из таблицы «Типографика · Onest» на доске 437:2.

| Токен | Роль | Начертание, вес | Размер, pt | Интерлиньяж, pt | Трекинг | Где | Имя в Swift (предложение) |
|---|---|---|---|---|---|---|---|
| `typography.display` | Display | Bold, 700 | 36 | 40 | −3 % | баланс на главной, крупные суммы в героях и полях суммы | `EmitFont.display` |
| `typography.number` | Number | Bold, 700 | 30 | auto (образец 38) | −3 % | число на плитке бенто | `EmitFont.number` |
| `typography.title` | Title | Bold, 700 | 22 | auto (образец 28) | −2 % | заголовок шторки и экранов статуса | `EmitFont.title` |
| `typography.h2` | H2 | SemiBold, 600 | 20 | auto (образец 26) | −1 % | заголовок плитки, шапки экрана, шторки | `EmitFont.h2` |
| `typography.body` | Body | SemiBold, 600 | 15 | auto (образец 19) | 0 | заголовки строк: операции, настройки, контакты | `EmitFont.body` |
| `typography.body-value` | Body · value | SemiBold, 600 | 14 | auto (образец 18) | −1 % | значения KV-строк, суммы в списках | `EmitFont.bodyValue` |
| `typography.body-regular` | Body · regular | Regular, 400 | 14 | 20 | 0 | подписи KV, описания в баннерах | `EmitFont.bodyRegular` |
| `typography.caption` | Caption | Regular, 400 | 12 | 16 | 0 | подзаголовки строк, подсказки полей, подписи доков | `EmitFont.caption` |
| `typography.caption-min` | Caption · min | Medium, 500 | 11 | auto (образец 14) | 0 | подписи иконок услуг и партнёров, минимальный размер в продукте | `EmitFont.captionMin` |

- Интерлиньяж auto в макете означает высоту строки по метрикам шрифта. В `$value` для таких ролей стоит высота однострочного образца на доске, в `$extensions["emit.lineHeight"]` записано, что в Figma стоит auto. В коде для этих ролей можно не задавать высоту строки.
- Трекинг в Figma задан в процентах от размера, в JSON он пересчитан в px: размер × процент. Исходный процент лежит в `emit.figma.letterSpacing`.
- Вес числом: Bold 700, SemiBold 600, Medium 500, Regular 400 по стандартной шкале OpenType.

### Dynamic Type

С блока «Dynamic Type» (`464:57`): масштаб обязателен, на iOS через `UIFontMetrics`, Onest привязан к стилям текста iOS (`UIFont.TextStyle`), а не к стилям Figma. Проверка на размере AX5 (около 200 % для Body).

| Роль | База → AX | Поведение раскладки при AX |
|---|---|---|
| Display | Bold 36 → ×1,35 → 49 pt | переносится по словам («UZS» уходит на вторую строку), не сжимается; герой-карточка растёт по высоте |
| Number | Bold 30 → ×1,35 → 41 pt | плитка растёт по содержимому (HUG); сетка 2 колонки → 1 колонка |
| Title | Bold 22 → ×1,5 → 33 pt | заголовок экрана в 2 строки; контент сдвигается вниз, а не перекрывается |
| H2 | SemiBold 20 → ×1,5 → 30 pt | заголовок плитки и секции: FILL + перенос; «заголовок · сумма» секции вертикально |
| Body | SemiBold 15 → ×2 → 30 pt | заголовок строки; сумма операции переезжает под заголовок, иконка остаётся слева сверху |
| Body · value | SemiBold 14 → ×2 → 28 pt | KV-строка становится вертикальной: подпись сверху, значение снизу, выравнивание слева |
| Body · regular | Regular 14 → ×2 → 28 pt | описания переносятся, высота строки растёт; кнопка CTA на всю ширину, подпись в 2 строки |
| Caption | Regular 12 → ×2 → 24 pt | подзаголовки строк переносятся; чипы фильтров в несколько рядов (wrap) |
| Caption · min | Medium 11 → ×2 → 22 pt | подписи иконок услуг; Status bar, Tab bar и Home indicator не масштабируются |

Правила раскладки при AX: сетки 2 × N становятся 1 × N; пары «подпись · значение» и «заголовок · сумма» переходят в вертикальный стек; декоративный Card peek скрывается; CTA на всю ширину, подпись в 2 строки; высота строк и плиток по содержимому, цель касания не меньше 44; экраны прокручиваются целиком. Status bar, Tab bar и Home indicator не масштабируются. Образцы: раздел «Accessibility · Dynamic Type AX» на странице 04 · UI.

Какой стиль `UIFont.TextStyle` соответствует каждой роли, в файле не записано. В JSON поле `emit.ios.textStyle` пустое (`null`), пока соответствие не подтверждено.

## Шрифт

- В продукте только Onest. Inter встречается только в служебных досках документации файла.
- Начертания в макетах: Bold, SemiBold, Medium, Regular.
- Текст меньше 11 pt не используется. Исключение: бейджи платёжных систем HUMO, UZCARD и VISA на карточках, 10 pt. Системные поверхности iOS не подчиняются этому правилу: в виджете экрана блокировки знак «E» Onest Bold 9,9 pt (кадры 819:37684 и 821:37837), в Пункте управления подписи «Скан QR» и «Мой QR» Onest Medium 10 pt (кадры 819:51319 и 819:51393, тёмные 821:37942 и 821:38003). Подписи Пункта управления рисует система. В «Отчёте о продукте · 2026-11-10» это Onest Bold 10; отдельной роли в таблице типографики у бейджа нет.
- Суммы: разряды через пробел, «UZS» через пробел справа, минус и плюс перед числом, десятичных нет, выравнивание по правому краю. В интерфейсе внутри сумм и перед «UZS» стоит неразрывный пробел.
- Запас на длину текста около 30 % ширины контейнера: кнопки и строки не должны ломаться при удлинении текста на треть.
- Файлы шрифта, лицензия и имена PostScript в файле и документах проекта не записаны: подтвердить у владельца.
