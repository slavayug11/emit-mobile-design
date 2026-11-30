// Сгенерировано scripts/generate_theme.py из design-tokens.json. Не править руками.

export const lightColors = {
  bg: '#F4F3EE', // фон экрана
  surface: '#FFFFFF', // белые карточки
  ink: '#141414', // структура: кнопки, текст, активный таб
  text2: '#6F6E6A', // вторичный текст
  onInk: '#FFFFFF', // текст и иконки на чёрном
  sun: '#FFCB3D', // Emit и деньги пользователя
  mint: '#A8E8CF', // UzAvto
  rose: '#F7B7D2', // покупки в рассрочку
  success: '#166534', // успех, только текст и точка
  warning: '#9A5B00', // ожидание, не жёлтый
  error: '#B91C1C', // ошибка
  incoming: '#0E6B4E', // входящие суммы
  line: '#E6E3DA', // разделители и пунктир
  cardHumo: '#0D7D7F', // обводка и бейдж HUMO
  cardUzcard: '#1E5EFF', // обводка и бейдж UZCARD; одинаково в обеих темах намеренно
  cardVisa: '#1A1F71', // обводка и бейдж Visa
  text2Tint: '#4F4E49', // вторичный текст на цветных поверхностях (sun, mint, rose, line), контраст ≥ 5:1
  successOnInk: '#7FD9A6', // успех на поверхностях ink (чёрных в Light)
  warningOnInk: '#F2C66D', // ожидание на поверхностях ink (чёрных в Light)
  errorOnInk: '#FF9A93', // ошибка на поверхностях ink (чёрных в Light)
  onBrand: '#FFFFFF', // текст и иконки на заливках карт (card/humo, card/uzcard, card/visa), белый в обеих темах
} as const;

export const darkColors: Record<keyof typeof lightColors, string> = {
  bg: '#171716',
  surface: '#262522',
  ink: '#F4F3EE',
  text2: '#A9A79F',
  onInk: '#141414',
  sun: '#6E5200',
  mint: '#1E5A47',
  rose: '#6A2E48',
  success: '#5ED08F',
  warning: '#F0B54A',
  error: '#FF8078',
  incoming: '#62D6A8',
  line: '#403F39',
  cardHumo: '#0B7375',
  cardUzcard: '#1E5EFF',
  cardVisa: '#444CC4',
  text2Tint: '#DDD8CB',
  successOnInk: '#166534',
  warningOnInk: '#9A5B00',
  errorOnInk: '#B91C1C',
  onBrand: '#FFFFFF',
};

export type EmitColors = typeof darkColors;

export const radius = {
  tile: 28,
  card: 24,
  field: 20,
  pill: 999,
} as const;

export const space = {
  xs: 4,
  sm: 8,
  md: 12,
  lg: 16,
  xl: 20,
  '2xl': 24,
} as const;

export const size = {
  tapSm: 44,
  tapMd: 48,
  tapLg: 52,
  button: 52,
} as const;

/** Роли текста Onest. fontFamily — имя файла шрифта, подключённого через expo-font. */
export const typography = {
  display: { fontFamily: 'Onest-Bold', fontSize: 36, lineHeight: 40, letterSpacing: -1.08 }, // баланс на главной, крупные суммы в героях и полях суммы
  number: { fontFamily: 'Onest-Bold', fontSize: 30, lineHeight: 38, letterSpacing: -0.9 }, // число на плитке бенто
  title: { fontFamily: 'Onest-Bold', fontSize: 22, lineHeight: 28, letterSpacing: -0.44 }, // заголовок шторки и экранов статуса
  h2: { fontFamily: 'Onest-SemiBold', fontSize: 20, lineHeight: 26, letterSpacing: -0.2 }, // заголовок плитки, шапки экрана, шторки
  body: { fontFamily: 'Onest-SemiBold', fontSize: 15, lineHeight: 19, letterSpacing: 0 }, // заголовки строк: операции, настройки, контакты
  bodyValue: { fontFamily: 'Onest-SemiBold', fontSize: 14, lineHeight: 18, letterSpacing: -0.14 }, // значения KV-строк, суммы в списках
  bodyRegular: { fontFamily: 'Onest-Regular', fontSize: 14, lineHeight: 20, letterSpacing: 0 }, // подписи KV, описания в баннерах
  caption: { fontFamily: 'Onest-Regular', fontSize: 12, lineHeight: 16, letterSpacing: 0 }, // подзаголовки строк, подсказки полей, подписи доков
  captionMin: { fontFamily: 'Onest-Medium', fontSize: 11, lineHeight: 14, letterSpacing: 0 }, // подписи иконок услуг и партнёров, минимальный размер в продукте
} as const;
