// Суммы Emit: разряды и «UZS» через неразрывный пробел, минус U+2212, без десятичных.
const NBSP = ' ';

export function formatUzs(value: number, showPlus = false): string {
  const abs = Math.round(Math.abs(value));
  const body = String(abs).replace(/\B(?=(\d{3})+(?!\d))/g, NBSP);
  const sign = value < 0 ? '−' : showPlus && value > 0 ? '+' : '';
  return `${sign}${body}${NBSP}UZS`;
}

/** «HUMO •• 4521» */
export function formatCard(brand: string, last4: string): string {
  return `${brand}${NBSP}••${NBSP}${last4}`;
}
