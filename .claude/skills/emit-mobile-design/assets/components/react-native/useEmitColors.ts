// Цвета текущей темы системы. Своего переключателя темы в приложении нет.
import { useColorScheme } from 'react-native';
import { darkColors, lightColors, type EmitColors } from './emit-theme';

export function useEmitColors(): EmitColors {
  return useColorScheme() === 'dark' ? darkColors : lightColors;
}
