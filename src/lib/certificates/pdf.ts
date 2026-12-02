import { PDFDocument, StandardFonts, rgb, type PDFFont } from "pdf-lib";
import QRCode from "qrcode";

export type CertificateData = {
  verificationCode: string;
  holderName: string;
  holderDocument?: string | null;
  courseTitle: string;
  courseCode: string;
  courseVersion?: string | null;
  durationMinutes?: number | null;
  issuerName: string;
  issuedAt: Date;
  expiresAt?: Date | null;
  score?: number | null;
  showScore?: boolean;
  signerName?: string | null;
  signerTitle?: string | null;
  primaryColor?: string;
  verifyBaseUrl: string;
};

function hexToRgb(hex = "#0B3D91") {
  const n = parseInt(hex.replace("#", ""), 16);
  return rgb(((n >> 16) & 255) / 255, ((n >> 8) & 255) / 255, (n & 255) / 255);
}

/** Elimina caracteres fuera de WinAnsi para las fuentes estándar del PDF. */
function safe(text: string) {
  return text.normalize("NFC").replace(/[^\x20-\x7E -ÿ]/g, "");
}

function centered(page: ReturnType<PDFDocument["addPage"]>, text: string, y: number, font: PDFFont, size: number, color = rgb(0.1, 0.1, 0.1)) {
  const t = safe(text);
  const width = font.widthOfTextAtSize(t, size);
  page.drawText(t, { x: (page.getWidth() - width) / 2, y, size, font, color });
}

const fmtDate = (d: Date) =>
  d.toLocaleDateString("es-PY", { day: "2-digit", month: "long", year: "numeric", timeZone: "America/Asuncion" });

/** Genera el certificado digital (A4 apaisado) con código QR de verificación pública. */
export async function renderCertificatePdf(c: CertificateData): Promise<Uint8Array> {
  const pdf = await PDFDocument.create();
  pdf.setTitle(`Certificado ${c.courseCode} - ${c.holderName}`);
  pdf.setAuthor(c.issuerName);
  pdf.setCreator("FP Academia Corporativa - Fusión Profesional");
  const page = pdf.addPage([841.89, 595.28]);
  const regular = await pdf.embedFont(StandardFonts.Helvetica);
  const bold = await pdf.embedFont(StandardFonts.HelveticaBold);
  const brand = hexToRgb(c.primaryColor);
  const { width, height } = page.getSize();

  page.drawRectangle({ x: 20, y: 20, width: width - 40, height: height - 40, borderColor: brand, borderWidth: 3 });
  page.drawRectangle({ x: 20, y: height - 70, width: width - 40, height: 50, color: brand });
  centered(page, c.issuerName.toUpperCase(), height - 52, bold, 18, rgb(1, 1, 1));

  centered(page, "CERTIFICADO DE APROBACIÓN", height - 130, bold, 28, brand);
  centered(page, "Se certifica que", height - 175, regular, 14);
  centered(page, c.holderName, height - 215, bold, 26);
  if (c.holderDocument) centered(page, `Documento: ${c.holderDocument}`, height - 238, regular, 11, rgb(0.35, 0.35, 0.35));
  centered(page, "ha completado y aprobado satisfactoriamente el curso", height - 270, regular, 14);
  centered(page, `${c.courseCode} · ${c.courseTitle}`, height - 302, bold, 18, brand);

  const details: string[] = [];
  if (c.durationMinutes) details.push(`Duración: ${Math.round(c.durationMinutes / 60 * 10) / 10} h`);
  if (c.showScore !== false && c.score != null) details.push(`Calificación: ${c.score}/100`);
  details.push(`Emitido: ${fmtDate(c.issuedAt)}`);
  if (c.expiresAt) details.push(`Vigente hasta: ${fmtDate(c.expiresAt)}`);
  if (c.courseVersion) details.push(`Versión ${c.courseVersion}`);
  centered(page, details.join("   |   "), height - 335, regular, 11, rgb(0.3, 0.3, 0.3));

  if (c.signerName) {
    page.drawLine({ start: { x: 110, y: 120 }, end: { x: 330, y: 120 }, thickness: 1, color: rgb(0.4, 0.4, 0.4) });
    page.drawText(safe(c.signerName), { x: 110, y: 104, size: 12, font: bold });
    if (c.signerTitle) page.drawText(safe(c.signerTitle), { x: 110, y: 89, size: 10, font: regular });
  }

  const verifyUrl = `${c.verifyBaseUrl.replace(/\/$/, "")}/verificar/${c.verificationCode}`;
  const qrPng = await QRCode.toBuffer(verifyUrl, { errorCorrectionLevel: "M", margin: 1, width: 300 });
  const qr = await pdf.embedPng(qrPng);
  page.drawImage(qr, { x: width - 175, y: 60, width: 110, height: 110 });
  page.drawText(`Código: ${c.verificationCode}`, { x: width - 190, y: 46, size: 9, font: bold });
  page.drawText("Verifique la autenticidad escaneando el QR", { x: width - 240, y: 34, size: 8, font: regular, color: rgb(0.4, 0.4, 0.4) });
  page.drawText(safe("FP Academia Corporativa · Una solución de Fusión Profesional"), {
    x: 40, y: 34, size: 8, font: regular, color: rgb(0.45, 0.45, 0.45),
  });
  return pdf.save();
}
