// Кнопка Emit (Figma: Button 286:168). Пилюля L 52 или M 44, подпись SemiBold 16 или 14.
// Неактивная: заливка line, подпись text2Tint, без прозрачности.
import { Pressable, StyleSheet, Text } from 'react-native';
import { size } from './emit-theme';
import { useEmitColors } from './useEmitColors';

export type EmitButtonKind = 'black' | 'white' | 'sun' | 'mint';

interface EmitButtonProps {
  label: string;
  onPress: () => void;
  kind?: EmitButtonKind;
  large?: boolean;
  disabled?: boolean;
}

export function EmitButton({ label, onPress, kind = 'black', large = true, disabled = false }: EmitButtonProps) {
  const c = useEmitColors();
  const fills: Record<EmitButtonKind, string> = { black: c.ink, white: c.surface, sun: c.sun, mint: c.mint };
  const bg = disabled ? c.line : fills[kind];
  const fg = disabled ? c.text2Tint : kind === 'black' ? c.onInk : c.ink;
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityState={{ disabled }}
      disabled={disabled}
      onPress={onPress}
      style={({ pressed }: { pressed: boolean }) => [
        styles.base,
        { minHeight: large ? size.button : size.tapSm, backgroundColor: bg },
        pressed && !disabled ? styles.pressed : null,
      ]}
    >
      <Text style={[large ? styles.labelL : styles.labelM, { color: fg }]}>{label}</Text>
    </Pressable>
  );
}

const styles = StyleSheet.create({
  base: { borderRadius: 999, paddingHorizontal: 20, paddingVertical: 8, alignItems: 'center', justifyContent: 'center', alignSelf: 'stretch' },
  pressed: { transform: [{ scale: 0.98 }] },
  labelL: { fontFamily: 'Onest-SemiBold', fontSize: 16, lineHeight: 20, textAlign: 'center' },
  labelM: { fontFamily: 'Onest-SemiBold', fontSize: 14, lineHeight: 18, textAlign: 'center' },
});
