# Иконки Emit App · SVG

Выгрузка набора Icon из Figma, файл «Mobile-UX», страница «🧩 Components» (`4:12`), набор `286:126`: [открыть в Figma](https://www.figma.com/design/K8BEXXN0ovbAqCXMGfdBL1/Mobile-UX?node-id=286-126). 57 иконок, по одному файлу SVG на иконку. 26 ноября 2026.

## Что внутри

- Размер каждой иконки 24 × 24, `viewBox="0 0 24 24"`.
- Только штрих, заливки нет (`fill="none"`). Концы и стыки линий скруглены (`stroke-linecap="round"`, `stroke-linejoin="round"`). Исключение: `wifiOff.svg` без скруглений (концы и стыки по умолчанию), так в Figma; вопрос дизайнеру открыт.
- Цвет штриха `currentColor`. В Figma штрих имеет цвет color/ink светлой темы, `#141414`: при выгрузке он заменён на `currentColor`, жёсткого цвета в файлах нет.
- Имя файла равно значению свойства Name у варианта в Figma, регистр сохранён: `home.svg`, `chevL.svg`, `eyeOff.svg`.

## Толщина штриха

Значение прочитано из Figma, у иконок оно разное:

- 1,75: 33 иконки. Это `home`, `grid`, `card`, `send`, `qr`, `clock`, `bell`, `chevL`, `chevR`, `arr`, `car`, `bag`, `user`, `eye`, `info`, `plus`, `check`, `close`, `zap`, `flame`, `droplet`, `phone`, `wifi`, `search`, `store`, `percent`, `calendar`, `cart`, `file`, `shield`, `utensils`, `wifiOff`, `alert`.
- 2: 24 иконки. Это `gear`, `globe`, `moon`, `logout`, `lock`, `headset`, `filter`, `download`, `repeat`, `camera`, `flash`, `image`, `copy`, `share`, `trash`, `pencil`, `users`, `building`, `faceid`, `fingerprint`, `smartphone`, `key`, `message`, `eyeOff`.

Толщину не нормализовали: файлы повторяют Figma. Есть вопрос дизайнеру, одинаковая ли она по замыслу.

## Список иконок

home, grid, card, send, qr, clock, bell, chevL, chevR, arr, car, bag, user, eye, info, plus, check, close, zap, flame, droplet, phone, wifi, search, store, percent, calendar, cart, file, shield, utensils, gear, globe, moon, logout, lock, headset, filter, download, repeat, camera, flash, image, copy, share, trash, pencil, users, building, faceid, fingerprint, smartphone, key, message, eyeOff, wifiOff, alert.

`send` и `arr` нарисованы одинаково (одна и та же стрелка); оставлены под двумя именами, как в наборе Figma.

## Как красить

Цвет штриха берётся из текущего цвета: у веб-представления это `color`, в нативном коде это tint или template-цвет иконки. Подставляйте цвет из токенов проекта (доска «1 · Токены» на странице «06 · Handoff»), в самих файлах цвет не меняйте.

Цвет иконки на конкретном экране смотрите в Dev Mode на нужном экземпляре иконки.

## Где в Figma и как выгрузить заново

- Набор Icon: страница «🧩 Components», узел `286:126`, 57 вариантов со свойством Name.
- У каждого варианта включена настройка экспорта SVG: в Dev Mode выберите иконку и нажмите «Export».
- Выгрузка из Figma отличается от файлов в этой папке только цветом штриха: в Figma он `#141414` (color/ink светлой темы), в папке заменён на `currentColor`. После выгрузки замените цвет так же.
- Если иконку добавят или изменят, обновите файл в этой папке по тому же имени и с той же заменой цвета.
