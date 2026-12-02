import Link from "next/link";
import { requirePlatformAdmin } from "@/lib/auth/session";

const NAV = [["/admin", "Clientes"], ["/admin/planes", "Planes y precios"], ["/admin/biblioteca", "Biblioteca global"]] as const;

export default async function AdminLayout({ children }: { children: React.ReactNode }) {
  await requirePlatformAdmin();
  return (
    <div className="min-h-screen">
      <header className="border-b border-slate-200 bg-[var(--brand)] text-white dark:border-slate-800">
        <div className="mx-auto flex max-w-7xl flex-wrap items-center justify-between gap-3 px-4 py-3">
          <div><p className="font-semibold">Consola de Fusión Profesional</p><p className="text-xs text-white/70">FP Academia Corporativa</p></div>
          <nav className="flex flex-wrap gap-1 text-sm">
            {NAV.map(([h, l]) => <Link key={h} href={h} className="rounded-md px-3 py-1.5 hover:bg-white/10">{l}</Link>)}
            <form action="/auth/salir" method="post"><button className="rounded-md px-3 py-1.5 text-white/70 hover:bg-white/10">Salir</button></form>
          </nav>
        </div>
      </header>
      <main className="mx-auto max-w-7xl space-y-6 px-4 py-6">{children}</main>
    </div>
  );
}
