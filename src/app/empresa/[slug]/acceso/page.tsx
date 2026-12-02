import { notFound } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { DocumentLoginForm, PasswordLoginForm } from "@/app/login/login-form";

type Info = { trade_name: string; primary_color: string; active: boolean } | null;

export default async function TenantLogin({ params, searchParams }: { params: Promise<{ slug: string }>; searchParams: Promise<{ next?: string }> }) {
  const { slug } = await params;
  const { next } = await searchParams;
  const supabase = await createClient();
  const { data } = await supabase.rpc("tenant_public_info", { p_slug: slug });
  const info = data as Info;
  if (!info) notFound();
  return (
    <main className="flex min-h-screen items-center justify-center px-4" style={{ ["--brand" as string]: info.primary_color }}>
      <Card className="w-full max-w-md">
        <CardHeader>
          <div className="h-1.5 w-16 rounded bg-[var(--brand)]" />
          <CardTitle className="text-xl">{info.trade_name}</CardTitle>
          <CardDescription>Academia corporativa · FP Academia Corporativa</CardDescription>
        </CardHeader>
        <CardContent className="space-y-6">
          {!info.active && <p className="rounded bg-amber-50 p-3 text-sm text-amber-800">El acceso de esta empresa está temporalmente suspendido.</p>}
          <section><h2 className="mb-3 text-sm font-semibold">Con correo electrónico</h2><PasswordLoginForm next={next ?? `/empresa/${slug}`} /></section>
          <div className="border-t border-slate-200 dark:border-slate-800" />
          <section><h2 className="mb-3 text-sm font-semibold">Sin correo: documento y código</h2><DocumentLoginForm slug={slug} next={next} /></section>
        </CardContent>
      </Card>
    </main>
  );
}
