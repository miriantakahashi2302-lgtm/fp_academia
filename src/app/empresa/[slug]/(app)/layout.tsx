import Link from "next/link";
import { getTenantContext } from "@/lib/auth/session";
import type { Capability } from "@/lib/auth/permissions";
import { ROLE_LABELS } from "@/lib/auth/permissions";

const NAV: { href: string; label: string; cap?: Capability }[] = [
  { href: "", label: "Panel" },
  { href: "/mis-cursos", label: "Mis cursos", cap: "learning.self" },
  { href: "/solicitudes", label: "Solicitudes de cursos" },
  { href: "/funcionarios", label: "Funcionarios", cap: "employees.read" },
  { href: "/equipo", label: "Mi equipo", cap: "team.read" },
  { href: "/cursos", label: "Catálogo", cap: "courses.author" },
  { href: "/biblioteca", label: "Biblioteca", cap: "library.activate" },
  { href: "/asignaciones", label: "Asignaciones", cap: "enrollments.manage" },
  { href: "/informes", label: "Informes", cap: "reports.read" },
  { href: "/configuracion", label: "Configuración", cap: "branding.manage" },
];

export default async function TenantLayout({ children, params }: { children: React.ReactNode; params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const ctx = await getTenantContext(slug);
  const items = NAV.filter((n) => !n.cap || ctx.can(n.cap));
  return (
    <div style={{ ["--brand" as string]: ctx.tenant.primary_color, ["--brand-2" as string]: ctx.tenant.secondary_color }} className="min-h-screen">
      <header className="border-b border-slate-200 bg-white dark:border-slate-800 dark:bg-slate-900">
        <div className="mx-auto flex max-w-7xl flex-wrap items-center justify-between gap-3 px-4 py-3">
          <div className="flex items-center gap-3">
            <span className="h-8 w-1.5 rounded bg-[var(--brand)]" />
            <div>
              <p className="font-semibold leading-tight">{ctx.tenant.trade_name}</p>
              <p className="text-xs text-slate-500">{ctx.roles.map((r) => ROLE_LABELS[r]).join(" · ")}</p>
            </div>
          </div>
          <form action="/auth/salir" method="post"><button className="text-sm text-slate-500 hover:underline">Cerrar sesión</button></form>
        </div>
        <nav className="mx-auto flex max-w-7xl gap-1 overflow-x-auto px-4 pb-2 text-sm">
          {items.map((n) => (
            <Link key={n.href} href={`/empresa/${slug}${n.href}`} className="whitespace-nowrap rounded-md px-3 py-1.5 hover:bg-slate-100 dark:hover:bg-slate-800">{n.label}</Link>
          ))}
        </nav>
      </header>
      {ctx.tenant.subscription_status === "suspended" || ctx.tenant.subscription_status === "cancelled" ? (
        <div className="bg-amber-100 px-4 py-2 text-center text-sm text-amber-900">La suscripción está inactiva: la plataforma funciona en modo solo lectura.</div>
      ) : null}
      <main className="mx-auto max-w-7xl px-4 py-6">{children}</main>
      <footer className="py-6 text-center text-xs text-slate-400">FP Academia Corporativa · Transformamos el conocimiento en resultados.</footer>
    </div>
  );
}
