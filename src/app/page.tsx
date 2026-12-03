import Link from "next/link";
import { createClient } from "@supabase/supabase-js";
import { publicEnv } from "@/lib/env";
import { fmtMoney } from "@/lib/utils";

export const revalidate = 300; // los precios se administran en /admin/planes

type PublicPlan = { code: string; name: string; description: string | null; currency: string; price_monthly: number; price_yearly: number; max_users: number; allows_custom_courses: boolean; allows_custom_subdomain: boolean };

async function getPlans(): Promise<PublicPlan[]> {
  // Durante la compilación puede no haber base disponible: se muestra el texto alternativo.
  // En ejecución, un error se lanza para que Next.js conserve la última versión buena de la
  // página (regeneración incremental) en lugar de guardar en caché una portada sin precios.
  const building = process.env.NEXT_PHASE === "phase-production-build";
  try {
    const sb = createClient(publicEnv.NEXT_PUBLIC_SUPABASE_URL, publicEnv.NEXT_PUBLIC_SUPABASE_ANON_KEY, { auth: { persistSession: false } });
    const { data, error } = await sb.rpc("public_plans");
    if (error) throw new Error(error.message);
    return (data ?? []) as PublicPlan[];
  } catch (e) {
    if (building) return [];
    throw e;
  }
}
import { CATALOG } from "../../content/catalog";
import { ACADEMIES } from "../../content/types";

const FEATURES = [
  ["Multiempresa seguro", "Cada organización opera en un entorno privado con aislamiento de datos a nivel de base de datos."],
  ["Biblioteca profesional", "Cursos de ciberseguridad, IA, calidad y BPM listos para asignar, con evaluaciones y certificados."],
  ["Inducción automática", "Reglas por cargo y sector asignan capacitaciones al incorporar o mover funcionarios."],
  ["Certificados verificables", "Certificados PDF con código QR de verificación pública y control de vencimientos."],
  ["Informes de cumplimiento", "Avance por curso, sector y funcionario para RRHH, supervisores y auditores."],
  ["IA con control humano", "Generación asistida de evaluaciones, siempre revisada por un instructor antes de publicarse."],
];

export default async function Home() {
  const plans = await getPlans();
  const byAcademy = Object.entries(ACADEMIES).map(([code, a]) => ({
    code, name: a.name, courses: CATALOG.filter((c) => c.code.startsWith(code)),
  }));
  return (
    <main>
      <section className="bg-[var(--brand)] text-white">
        <div className="mx-auto max-w-6xl px-4 py-16 sm:py-24">
          <p className="text-sm font-semibold tracking-wide text-[var(--brand-2)]">UNA SOLUCIÓN TECNOLÓGICA DE FUSIÓN PROFESIONAL</p>
          <h1 className="mt-3 text-4xl font-bold sm:text-5xl">FP Academia Corporativa</h1>
          <p className="mt-4 text-xl sm:text-2xl">Transformamos el conocimiento en resultados.</p>
          <p className="mt-2 text-white/80">Capacitar. Evaluar. Medir. Mejorar.</p>
          <div className="mt-8 flex flex-wrap gap-3">
            <Link href="/login" className="rounded-md bg-white px-5 py-2.5 font-medium text-[var(--brand)]">Ingresar</Link>
            <a href="#planes" className="rounded-md border border-white/60 px-5 py-2.5 font-medium">Ver planes</a>
          </div>
        </div>
      </section>
      <section className="mx-auto grid max-w-6xl gap-4 px-4 py-14 sm:grid-cols-2 lg:grid-cols-3">
        {FEATURES.map(([t, d]) => (
          <div key={t} className="rounded-lg border border-slate-200 bg-white p-5 dark:border-slate-800 dark:bg-slate-900">
            <h2 className="font-semibold">{t}</h2>
            <p className="mt-1 text-sm text-slate-600 dark:text-slate-400">{d}</p>
          </div>
        ))}
      </section>
      <section className="mx-auto max-w-6xl px-4 pb-14">
        <h2 className="text-2xl font-bold">Biblioteca global de cursos</h2>
        <div className="mt-6 grid gap-6 md:grid-cols-2">
          {byAcademy.map((a) => (
            <div key={a.code}>
              <h3 className="font-semibold text-[var(--brand)]">{a.name}</h3>
              <ul className="mt-2 space-y-1 text-sm">
                {a.courses.map((c) => (
                  <li key={c.code} className="flex items-center justify-between gap-2">
                    <span><span className="font-mono text-slate-500">{c.code}</span> {c.title}</span>
                    <span className={`shrink-0 text-xs ${c.status === "complete" ? "text-emerald-600" : "text-slate-400"}`}>
                      {c.status === "complete" ? "Disponible" : "Próximamente"}
                    </span>
                  </li>
                ))}
              </ul>
            </div>
          ))}
        </div>
      </section>
      <section id="planes" className="mx-auto max-w-6xl px-4 pb-20">
        <h2 className="text-2xl font-bold">Planes</h2>
        <p className="mt-1 text-sm text-slate-500">Suscripción mensual o anual. Precios finales con IVA incluido salvo indicación contraria.</p>
        {plans.length === 0 ? (
          <p className="mt-6 text-slate-600">Consulte nuestros planes con el equipo comercial de Fusión Profesional.</p>
        ) : (
          <div className="mt-6 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
            {plans.map((p) => (
              <div key={p.code} className="rounded-lg border border-slate-200 bg-white p-5 dark:border-slate-800 dark:bg-slate-900">
                <h3 className="font-semibold">{p.name}</h3>
                <p className="mt-2 text-2xl font-bold">{Number(p.price_monthly) === 0 ? "Gratis" : fmtMoney(p.price_monthly, p.currency)}{Number(p.price_monthly) > 0 && <span className="text-sm font-normal text-slate-500">/mes</span>}</p>
                {Number(p.price_yearly) > 0 && <p className="text-xs text-slate-500">o {fmtMoney(p.price_yearly, p.currency)} por año</p>}
                <ul className="mt-3 space-y-1 text-sm text-slate-600 dark:text-slate-400">
                  <li>Hasta {p.max_users.toLocaleString("es-PY")} usuarios</li>
                  {p.description && <li>{p.description}</li>}
                  {p.allows_custom_courses && <li>Cursos propios</li>}
                  {p.allows_custom_subdomain && <li>Dominio propio</li>}
                </ul>
              </div>
            ))}
          </div>
        )}
      </section>
      <footer className="border-t border-slate-200 py-6 text-center text-sm text-slate-500 dark:border-slate-800">
        © {new Date().getFullYear()} Fusión Profesional · FP Academia Corporativa
      </footer>
    </main>
  );
}
