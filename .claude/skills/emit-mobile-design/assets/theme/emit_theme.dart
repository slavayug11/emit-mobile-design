// Сгенерировано scripts/generate_theme.py из design-tokens.json. Не править руками.
import 'package:flutter/widgets.dart';

class EmitColors {
  const EmitColors({required this.bg, required this.surface, required this.ink, required this.text2, required this.onInk, required this.sun, required this.mint, required this.rose, required this.success, required this.warning, required this.error, required this.incoming, required this.line, required this.cardHumo, required this.cardUzcard, required this.cardVisa, required this.text2Tint, required this.successOnInk, required this.warningOnInk, required this.errorOnInk, required this.onBrand});
  final Color bg; // фон экрана
  final Color surface; // белые карточки
  final Color ink; // структура: кнопки, текст, активный таб
  final Color text2; // вторичный текст
  final Color onInk; // текст и иконки на чёрном
  final Color sun; // Emit и деньги пользователя
  final Color mint; // UzAvto
  final Color rose; // покупки в рассрочку
  final Color success; // успех, только текст и точка
  final Color warning; // ожидание, не жёлтый
  final Color error; // ошибка
  final Color incoming; // входящие суммы
  final Color line; // разделители и пунктир
  final Color cardHumo; // обводка и бейдж HUMO
  final Color cardUzcard; // обводка и бейдж UZCARD; одинаково в обеих темах намеренно
  final Color cardVisa; // обводка и бейдж Visa
  final Color text2Tint; // вторичный текст на цветных поверхностях (sun, mint, rose, line), контраст ≥ 5:1
  final Color successOnInk; // успех на поверхностях ink (чёрных в Light)
  final Color warningOnInk; // ожидание на поверхностях ink (чёрных в Light)
  final Color errorOnInk; // ошибка на поверхностях ink (чёрных в Light)
  final Color onBrand; // текст и иконки на заливках карт (card/humo, card/uzcard, card/visa), белый в обеих темах
  static const light = EmitColors(
    bg: Color(0xFFF4F3EE),
    surface: Color(0xFFFFFFFF),
    ink: Color(0xFF141414),
    text2: Color(0xFF6F6E6A),
    onInk: Color(0xFFFFFFFF),
    sun: Color(0xFFFFCB3D),
    mint: Color(0xFFA8E8CF),
    rose: Color(0xFFF7B7D2),
    success: Color(0xFF166534),
    warning: Color(0xFF9A5B00),
    error: Color(0xFFB91C1C),
    incoming: Color(0xFF0E6B4E),
    line: Color(0xFFE6E3DA),
    cardHumo: Color(0xFF0D7D7F),
    cardUzcard: Color(0xFF1E5EFF),
    cardVisa: Color(0xFF1A1F71),
    text2Tint: Color(0xFF4F4E49),
    successOnInk: Color(0xFF7FD9A6),
    warningOnInk: Color(0xFFF2C66D),
    errorOnInk: Color(0xFFFF9A93),
    onBrand: Color(0xFFFFFFFF),
  );
  static const dark = EmitColors(
    bg: Color(0xFF171716),
    surface: Color(0xFF262522),
    ink: Color(0xFFF4F3EE),
    text2: Color(0xFFA9A79F),
    onInk: Color(0xFF141414),
    sun: Color(0xFF6E5200),
    mint: Color(0xFF1E5A47),
    rose: Color(0xFF6A2E48),
    success: Color(0xFF5ED08F),
    warning: Color(0xFFF0B54A),
    error: Color(0xFFFF8078),
    incoming: Color(0xFF62D6A8),
    line: Color(0xFF403F39),
    cardHumo: Color(0xFF0B7375),
    cardUzcard: Color(0xFF1E5EFF),
    cardVisa: Color(0xFF444CC4),
    text2Tint: Color(0xFFDDD8CB),
    successOnInk: Color(0xFF166534),
    warningOnInk: Color(0xFF9A5B00),
    errorOnInk: Color(0xFFB91C1C),
    onBrand: Color(0xFFFFFFFF),
  );
}

class EmitSize {
  static const double radiusTile = 28;
  static const double radiusCard = 24;
  static const double radiusField = 20;
  static const double radiusPill = 999;
  static const double spaceXs = 4;
  static const double spaceSm = 8;
  static const double spaceMd = 12;
  static const double spaceLg = 16;
  static const double spaceXl = 20;
  static const double space2xl = 24;
  static const double sizeTapSm = 44;
  static const double sizeTapMd = 48;
  static const double sizeTapLg = 52;
  static const double sizeButton = 52;
}

class EmitText {
  static const display = TextStyle(fontFamily: 'Onest', fontWeight: FontWeight.w700, fontSize: 36, height: 1.111, letterSpacing: -1.08); // баланс на главной, крупные суммы в героях и полях суммы
  static const number = TextStyle(fontFamily: 'Onest', fontWeight: FontWeight.w700, fontSize: 30, height: 1.267, letterSpacing: -0.9); // число на плитке бенто
  static const title = TextStyle(fontFamily: 'Onest', fontWeight: FontWeight.w700, fontSize: 22, height: 1.273, letterSpacing: -0.44); // заголовок шторки и экранов статуса
  static const h2 = TextStyle(fontFamily: 'Onest', fontWeight: FontWeight.w600, fontSize: 20, height: 1.3, letterSpacing: -0.2); // заголовок плитки, шапки экрана, шторки
  static const body = TextStyle(fontFamily: 'Onest', fontWeight: FontWeight.w600, fontSize: 15, height: 1.267, letterSpacing: 0); // заголовки строк: операции, настройки, контакты
  static const bodyValue = TextStyle(fontFamily: 'Onest', fontWeight: FontWeight.w600, fontSize: 14, height: 1.286, letterSpacing: -0.14); // значения KV-строк, суммы в списках
  static const bodyRegular = TextStyle(fontFamily: 'Onest', fontWeight: FontWeight.w400, fontSize: 14, height: 1.429, letterSpacing: 0); // подписи KV, описания в баннерах
  static const caption = TextStyle(fontFamily: 'Onest', fontWeight: FontWeight.w400, fontSize: 12, height: 1.333, letterSpacing: 0); // подзаголовки строк, подсказки полей, подписи доков
  static const captionMin = TextStyle(fontFamily: 'Onest', fontWeight: FontWeight.w500, fontSize: 11, height: 1.273, letterSpacing: 0); // подписи иконок услуг и партнёров, минимальный размер в продукте
}
