import Link from "next/link";
import { redirect } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { getUser } from "@/lib/auth/session";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { ROLE_LABELS, type TenantRole } from "@/lib/auth/permissions";

export default async function MyTenants() {
  const user = await getUser();
  if (!user) redirect("/login");
  const supabase = await createClient();
  const [{ data: rows }, { data: pa }] = await Promise.all([
    supabase.from("memberships").select("role, tenants(slug, trade_name)").eq("user_id", user.id).eq("is_active", true),
    supabase.from("platform_admins").select("user_id").eq("user_id", user.id).maybeSingle(),
  ]);
  const tenants = new Map<string, { name: string; roles: TenantRole[] }>();
  for (const r of rows ?? []) {
    const t = r.tenants as unknown as { slug: string; trade_name: string } | null;
    if (!t) continue;
    const e = tenants.get(t.slug) ?? { name: t.trade_name, roles: [] };
    e.roles.push(r.role as TenantRole);
    tenants.set(t.slug, e);
  }
  if (!pa && tenants.size === 1) redirect(`/empresa/${[...tenants.keys()][0]}`);
  return (
    <main className="mx-auto max-w-2xl space-y-4 px-4 py-10">
      <h1 className="text-2xl font-bold">Mis espacios</h1>
      {pa && (
        <Link href="/admin" className="block"><Card><CardHeader><CardTitle>Consola de Fusión Profesional</CardTitle></CardHeader></Card></Link>
      )}
      {[...tenants].map(([slug, t]) => (
        <Link key={slug} href={`/empresa/${slug}`} className="block">
          <Card><CardHeader><CardTitle>{t.name}</CardTitle></CardHeader>
            <CardContent className="text-sm text-slate-500">{t.roles.map((r) => ROLE_LABELS[r]).join(" · ")}</CardContent></Card>
        </Link>
      ))}
      {!pa && tenants.size === 0 && <p className="text-slate-500">Su cuenta no está asociada a ninguna empresa activa.</p>}
    </main>
  );
}
