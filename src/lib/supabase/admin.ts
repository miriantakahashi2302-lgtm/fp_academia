import "server-only";
import { createClient } from "@supabase/supabase-js";
import { publicEnv } from "@/lib/env";

/**
 * Cliente con service_role: OMITE RLS. Usar solo en el servidor, para operaciones
 * que ya fueron autorizadas explícitamente en código (alta de usuarios en Auth,
 * trabajos en segundo plano, registro de consumo de IA). Nunca exponer al cliente.
 */
export function createAdminClient() {
  const key = process.env.SUPABASE_SERVICE_ROLE_KEY;
  if (!key) throw new Error("SUPABASE_SERVICE_ROLE_KEY no configurada");
  return createClient(publicEnv.NEXT_PUBLIC_SUPABASE_URL, key, {
    auth: { persistSession: false, autoRefreshToken: false },
  });
}
