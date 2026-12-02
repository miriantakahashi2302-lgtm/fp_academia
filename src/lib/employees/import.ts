import Papa from "papaparse";
import { z } from "zod";

/** Columnas de la plantilla de importación (orden de la plantilla descargable). */
export const IMPORT_COLUMNS = [
  "codigo_interno", "nombres", "apellidos", "documento", "correo", "telefono",
  "fecha_ingreso", "sucursal", "departamento", "sector", "cargo", "documento_supervisor",
] as const;

export const IMPORT_TEMPLATE_CSV =
  IMPORT_COLUMNS.join(",") +
  "\nEMP-001,María José,González Benítez,4567890,maria.gonzalez@empresa.com,+595981000000,2024-03-01,Casa Matriz,Operaciones,Logística,Auxiliar de depósito,1234567" +
  "\nEMP-002,Carlos,Ramírez,5678901,,+595982000000,2025-01-15,Sucursal Este,Operaciones,Producción,Operario,1234567\n";

const optional = z.string().trim().transform((v) => (v === "" ? null : v)).nullable().optional();

export const employeeRowSchema = z.object({
  codigo_interno: z.string().trim().min(1, "Código interno obligatorio").max(40),
  nombres: z.string().trim().min(1, "Nombres obligatorios").max(120),
  apellidos: z.string().trim().min(1, "Apellidos obligatorios").max(120),
  documento: z.string().trim().min(3, "Documento inválido").max(30).regex(/^[A-Za-z0-9.\-]+$/, "Documento con caracteres no permitidos"),
  correo: optional.pipe(z.string().email("Correo inválido").nullable().optional()),
  telefono: optional.pipe(z.string().regex(/^\+?[0-9 ()-]{6,20}$/, "Teléfono inválido").nullable().optional()),
  fecha_ingreso: optional.pipe(z.string().regex(/^\d{4}-\d{2}-\d{2}$/, "Fecha debe ser AAAA-MM-DD").nullable().optional()),
  sucursal: optional,
  departamento: optional,
  sector: optional,
  cargo: optional,
  documento_supervisor: optional,
});
export type EmployeeRow = z.infer<typeof employeeRowSchema>;

export type RowResult =
  | { line: number; ok: true; data: EmployeeRow }
  | { line: number; ok: false; errors: string[]; raw: Record<string, string> };

/** Neutraliza fórmulas al exportar/reimportar (inyección CSV). */
function sanitizeCell(v: string) {
  return v.replace(/^[=+\-@\t\r]+(?=[A-Za-z])/, "");
}

/**
 * Valida un CSV completo antes de importar: estructura, formato por fila y duplicados
 * dentro del archivo. No toca la base de datos.
 */
export function parseEmployeeCsv(text: string, maxRows = 5000): { rows: RowResult[]; headerErrors: string[] } {
  const parsed = Papa.parse<Record<string, string>>(text.replace(/^﻿/, ""), {
    header: true,
    skipEmptyLines: "greedy",
    transformHeader: (h) => h.trim().toLowerCase().normalize("NFD").replace(/[̀-ͯ]/g, "").replace(/\s+/g, "_"),
  });
  const headers = parsed.meta.fields ?? [];
  const missing = ["codigo_interno", "nombres", "apellidos", "documento"].filter((c) => !headers.includes(c));
  if (missing.length) return { rows: [], headerErrors: [`Faltan columnas obligatorias: ${missing.join(", ")}`] };
  if (parsed.data.length > maxRows) return { rows: [], headerErrors: [`El archivo supera el máximo de ${maxRows} filas`] };

  const seenCode = new Map<string, number>();
  const seenDoc = new Map<string, number>();
  const seenEmail = new Map<string, number>();
  const rows = parsed.data.map((raw, i): RowResult => {
    const line = i + 2;
    const clean = Object.fromEntries(Object.entries(raw).map(([k, v]) => [k, sanitizeCell(String(v ?? ""))]));
    const r = employeeRowSchema.safeParse(clean);
    if (!r.success) return { line, ok: false, errors: r.error.issues.map((x) => `${String(x.path[0])}: ${x.message}`), raw: clean };
    const errors: string[] = [];
    const dup = (m: Map<string, number>, key: string | null | undefined, label: string) => {
      if (!key) return;
      const k = key.toLowerCase();
      if (m.has(k)) errors.push(`${label} duplicado (también en línea ${m.get(k)})`);
      else m.set(k, line);
    };
    dup(seenCode, r.data.codigo_interno, "Código interno");
    dup(seenDoc, r.data.documento, "Documento");
    dup(seenEmail, r.data.correo, "Correo");
    if (r.data.documento_supervisor && r.data.documento_supervisor === r.data.documento) errors.push("Un funcionario no puede ser su propio supervisor");
    return errors.length ? { line, ok: false, errors, raw: clean } : { line, ok: true, data: r.data };
  });
  return { rows, headerErrors: [] };
}
