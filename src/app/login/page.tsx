import type { Metadata } from "next";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { PasswordLoginForm } from "./login-form";

export const metadata: Metadata = { title: "Ingresar" };

export default async function LoginPage({ searchParams }: { searchParams: Promise<{ next?: string }> }) {
  const { next } = await searchParams;
  return (
    <main className="flex min-h-screen items-center justify-center px-4">
      <Card className="w-full max-w-sm">
        <CardHeader>
          <CardTitle className="text-xl">FP Academia Corporativa</CardTitle>
          <CardDescription>Ingrese con su cuenta. Si su empresa le entregó un código de acceso, use el enlace de su empresa.</CardDescription>
        </CardHeader>
        <CardContent><PasswordLoginForm next={next} /></CardContent>
      </Card>
    </main>
  );
}
