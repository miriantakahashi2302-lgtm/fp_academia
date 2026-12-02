import { createHash } from "node:crypto";

/**
 * Correo técnico para funcionarios sin correo. Usa el dominio reservado `.invalid`
 * (RFC 2606) para que nunca sea entregable, y un hash para no exponer el documento.
 */
export function syntheticEmail(tenantId: string, document: string) {
  const norm = document.replace(/[.\-\s]/g, "").toUpperCase();
  const h = createHash("sha256").update(`${tenantId}:${norm}`).digest("hex").slice(0, 24);
  return `doc-${h}@sin-correo.invalid`;
}

/** Código de acceso aleatorio legible (sin caracteres ambiguos). */
export function generateAccessCode(length = 10) {
  const alphabet = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
  const bytes = crypto.getRandomValues(new Uint8Array(length));
  return Array.from(bytes, (b) => alphabet[b % alphabet.length]).join("");
}
