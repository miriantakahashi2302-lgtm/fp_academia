import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: { default: "FP Academia Corporativa", template: "%s · FP Academia Corporativa" },
  description: "Transformamos el conocimiento en resultados. Plataforma de capacitación corporativa de Fusión Profesional.",
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="es">
      <body className="min-h-screen antialiased">{children}</body>
    </html>
  );
}
