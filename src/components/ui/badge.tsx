import { cn } from "@/lib/utils";

const tones = {
  slate: "bg-slate-100 text-slate-700 dark:bg-slate-800 dark:text-slate-200",
  green: "bg-emerald-100 text-emerald-800 dark:bg-emerald-900/40 dark:text-emerald-300",
  amber: "bg-amber-100 text-amber-800 dark:bg-amber-900/40 dark:text-amber-300",
  red: "bg-red-100 text-red-800 dark:bg-red-900/40 dark:text-red-300",
  blue: "bg-blue-100 text-blue-800 dark:bg-blue-900/40 dark:text-blue-300",
} as const;

export function Badge({ tone = "slate", className, children }: { tone?: keyof typeof tones; className?: string; children: React.ReactNode }) {
  return <span className={cn("inline-flex items-center rounded-full px-2 py-0.5 text-xs font-medium", tones[tone], className)}>{children}</span>;
}

export const ENROLLMENT_STATUS: Record<string, { label: string; tone: keyof typeof tones }> = {
  assigned: { label: "Asignado", tone: "slate" },
  in_progress: { label: "En curso", tone: "blue" },
  completed: { label: "Aprobado", tone: "green" },
  failed: { label: "No aprobado", tone: "red" },
  expired: { label: "Vencido", tone: "amber" },
  cancelled: { label: "Cancelado", tone: "slate" },
};
