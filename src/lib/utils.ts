import { clsx, type ClassValue } from "clsx";
import { twMerge } from "tailwind-merge";
export function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs));
}
export const fmtDate = (d: string | Date | null | undefined) =>
  d ? new Date(d).toLocaleDateString("es-PY", { day: "2-digit", month: "short", year: "numeric" }) : "—";

/** Formatea montos según la moneda (guaraníes sin decimales: ₲ 350.000). */
export function fmtMoney(amount: number | string | null | undefined, currency = "PYG") {
  const n = Number(amount ?? 0);
  try {
    return new Intl.NumberFormat("es-PY", { style: "currency", currency, maximumFractionDigits: currency === "PYG" ? 0 : 2 }).format(n);
  } catch {
    return `${currency} ${n.toLocaleString("es-PY")}`;
  }
}
