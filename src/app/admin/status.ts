export const SUB_STATUS: Record<string, { label: string; tone: "green" | "amber" | "red" | "slate" | "blue" }> = {
  trial: { label: "Prueba", tone: "blue" },
  active: { label: "Activa", tone: "green" },
  past_due: { label: "Pago pendiente", tone: "amber" },
  suspended: { label: "Suspendida", tone: "red" },
  cancelled: { label: "Cancelada", tone: "slate" },
};
