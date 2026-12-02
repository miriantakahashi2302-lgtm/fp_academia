import { describe, expect, it } from "vitest";
import { PDFDocument } from "pdf-lib";
import { renderCertificatePdf } from "@/lib/certificates/pdf";

describe("Certificado PDF", () => {
  it("genera un PDF válido de una página con caracteres en español", async () => {
    const bytes = await renderCertificatePdf({
      verificationCode: "A1B2C3D4E5F60718",
      holderName: "María José Núñez",
      holderDocument: "4.567.890",
      courseTitle: "Metodología 5S",
      courseCode: "CA-001",
      courseVersion: "1.0.0",
      durationMinutes: 240,
      issuerName: "Empresa Demo S.A.",
      issuedAt: new Date("2026-12-01T12:00:00Z"),
      score: 92,
      signerName: "Lic. Ana Benítez",
      signerTitle: "Gerente de RRHH",
      verifyBaseUrl: "https://academia.example.com",
    });
    expect(Buffer.from(bytes.slice(0, 5)).toString()).toBe("%PDF-");
    const doc = await PDFDocument.load(bytes);
    expect(doc.getPageCount()).toBe(1);
    expect(doc.getTitle()).toContain("CA-001");
  });
});
