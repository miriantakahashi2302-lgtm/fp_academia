import { describe, expect, it } from "vitest";
import { IMPORT_TEMPLATE_CSV, parseEmployeeCsv } from "@/lib/employees/import";

describe("Importación de funcionarios", () => {
  it("la plantilla descargable es válida", () => {
    const { rows, headerErrors } = parseEmployeeCsv(IMPORT_TEMPLATE_CSV);
    expect(headerErrors).toEqual([]);
    expect(rows.every((r) => r.ok)).toBe(true);
    expect(rows).toHaveLength(2);
  });

  it("acepta funcionarios sin correo", () => {
    const { rows } = parseEmployeeCsv("codigo_interno,nombres,apellidos,documento,correo\nE1,Ana,Pérez,123456,\n");
    expect(rows[0]).toMatchObject({ ok: true, data: { correo: null } });
  });

  it("detecta columnas obligatorias faltantes", () => {
    const { headerErrors } = parseEmployeeCsv("nombres,apellidos\nA,B\n");
    expect(headerErrors[0]).toMatch(/codigo_interno/);
  });

  it("normaliza encabezados con tildes, mayúsculas y BOM", () => {
    const { rows } = parseEmployeeCsv("﻿Código Interno,Nombres,Apellidos,Documento\nE1,Ana,Pérez,123456\n");
    expect(rows[0].ok).toBe(true);
  });

  it("reporta errores por fila y duplicados dentro del archivo", () => {
    const csv = "codigo_interno,nombres,apellidos,documento,correo,fecha_ingreso\n" +
      "E1,Ana,Pérez,123456,ana@x.com,2024-01-01\n" +
      "E1,Luis,Gómez,123456,ana@x.com,01/02/2024\n" +
      "E3,,Gómez,99<script>,correo-malo,\n";
    const { rows } = parseEmployeeCsv(csv);
    expect(rows[0].ok).toBe(true);
    expect(rows[1].ok).toBe(false);
    if (!rows[1].ok) expect(rows[1].errors.join(" ")).toMatch(/fecha_ingreso/);
    expect(rows[2].ok).toBe(false);
    if (!rows[2].ok) {
      const e = rows[2].errors.join(" ");
      expect(e).toMatch(/nombres/);
      expect(e).toMatch(/documento/);
      expect(e).toMatch(/correo/);
    }
  });

  it("detecta duplicados cuando la fila es válida", () => {
    const { rows } = parseEmployeeCsv("codigo_interno,nombres,apellidos,documento\nE1,A,B,111\nE1,C,D,222\n");
    expect(rows[1].ok).toBe(false);
    if (!rows[1].ok) expect(rows[1].errors[0]).toMatch(/duplicado.*línea 2/);
  });

  it("neutraliza fórmulas (inyección CSV)", () => {
    const { rows } = parseEmployeeCsv("codigo_interno,nombres,apellidos,documento\nE1,=HYPERLINK(1),B,111\n");
    expect(rows[0].ok && rows[0].data.nombres.startsWith("=")).toBe(false);
  });
});
