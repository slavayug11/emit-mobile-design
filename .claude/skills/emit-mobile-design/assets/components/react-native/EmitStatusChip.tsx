// Чип статуса (Figma: Chip · Application status 579:25528). 29 по высоте, поля 7/12, Onest Medium 12.
// Таблица тонов — references/components.md, раздел 7; статусы MVP — references/bnpl-mvp.md.
import { StyleSheet, Text, View } from 'react-native';
import { useEmitColors } from './useEmitColors';

export type EmitStatusTone = 'sun' | 'mint' | 'rose' | 'surface' | 'error' | 'muted';

const TONES: Record<string, EmitStatusTone> = {
  'На рассмотрении': 'sun', 'Ожидает выдачи': 'sun', 'Запрошен резерв': 'sun', 'Заявка в банках': 'sun',
  'Взнос оплачен': 'sun', 'Кредит перечислен': 'sun', 'Авто закреплено': 'sun', 'Регистрация и номера': 'sun',
  'Одобрена': 'mint', 'Активна': 'mint', 'Выдан': 'mint', 'Кредит одобрен': 'mint', 'Выдано': 'mint', 'Кредит активен': 'mint',
  'Нужны другие условия': 'rose', 'Ожидает подписания': 'rose', 'Ожидает оплаты': 'rose', 'Ждёт взноса': 'rose',
  'Ждёт выдачи товара': 'rose', 'Нет в наличии': 'rose', 'Предложения банков': 'rose', 'Договоры подписаны': 'rose',
  'Готово к выдаче': 'rose',
  'Просрочка': 'error', 'Отклонена': 'error', 'Передана на взыскание': 'error',
  'Закрыта': 'muted', 'Отменена': 'muted', 'Не рассмотрена': 'muted', 'Истекла': 'muted', 'Возвращён': 'muted',
  'Закрыта возвратом': 'muted', 'Кредит закрыт': 'muted',
  // MVP рассрочки в магазине, как в кадрах 30.11.2026 (часть расходится с библиотекой, см. bnpl-mvp.md)
  'Ждёт получения': 'sun', 'Оформлен': 'sun', 'Истёк': 'muted', 'Отменён': 'surface',
};

export function statusTone(title: string): EmitStatusTone {
  if (title.startsWith('Просрочка ')) return 'rose'; // MV-43: «Просрочка 3 дня» нарисована розовой
  return TONES[title] ?? 'muted';
}

interface EmitStatusChipProps {
  title: string;
  tone?: EmitStatusTone;
}

export function EmitStatusChip({ title, tone }: EmitStatusChipProps) {
  const c = useEmitColors();
  const t = tone ?? statusTone(title);
  const outlined = t === 'error' || t === 'muted';
  const fill = { sun: c.sun, mint: c.mint, rose: c.rose, surface: c.surface, error: 'transparent', muted: 'transparent' }[t];
  const color = t === 'error' ? c.error : t === 'muted' ? c.text2 : c.ink;
  return (
    <View
      accessible
      accessibilityLabel={`Статус: ${title}`}
      style={[styles.chip, { backgroundColor: fill, borderColor: outlined ? c.line : 'transparent' }]}
    >
      <Text numberOfLines={1} style={[styles.label, { color }]}>{title}</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  chip: { alignSelf: 'flex-start', minHeight: 29, paddingVertical: 7, paddingHorizontal: 12, borderRadius: 999, borderWidth: 1, justifyContent: 'center' },
  label: { fontFamily: 'Onest-Medium', fontSize: 12, lineHeight: 15 },
});
