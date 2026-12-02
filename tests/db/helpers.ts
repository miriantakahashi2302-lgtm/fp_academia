import { readFileSync, readdirSync } from "node:fs";
import { join } from "node:path";
import { Client } from "pg";

/**
 * Crea una base de datos efímera, aplica shim + migraciones y devuelve un cliente
 * superusuario. Requiere TEST_DATABASE_URL apuntando a un servidor PostgreSQL ≥ 15
 * con un usuario capaz de crear bases (p. ej. postgres://postgres@localhost:5432/postgres).
 */
export async function createTestDb() {
  const adminUrl = process.env.TEST_DATABASE_URL ?? "postgres://postgres:postgres@localhost:5432/postgres";
  const dbName = `fpac_t_${Date.now()}_${Math.floor(Math.random() * 1e6)}`;
  const admin = new Client({ connectionString: adminUrl });
  await admin.connect();
  await admin.query(`create database ${dbName}`);
  await admin.end();

  const url = new URL(adminUrl);
  url.pathname = `/${dbName}`;
  const db = new Client({ connectionString: url.toString() });
  await db.connect();

  const root = join(__dirname, "..", "..", "supabase");
  await db.query(readFileSync(join(root, "tests", "local_shim.sql"), "utf8"));
  for (const f of readdirSync(join(root, "migrations")).sort()) {
    await db.query(readFileSync(join(root, "migrations", f), "utf8"));
  }

  const drop = async () => {
    await db.end();
    const a = new Client({ connectionString: adminUrl });
    await a.connect();
    await a.query(`drop database if exists ${dbName} with (force)`);
    await a.end();
  };
  return { db, drop };
}

/** Ejecuta fn dentro de una transacción como el usuario indicado (rol authenticated + JWT sub). */
export async function asUser<T>(db: Client, userId: string | null, fn: () => Promise<T>): Promise<T> {
  await db.query("begin");
  try {
    if (userId) {
      await db.query("set local role authenticated");
      await db.query("select set_config('request.jwt.claims', $1, true)", [JSON.stringify({ sub: userId, role: "authenticated" })]);
    } else {
      await db.query("set local role anon");
    }
    const r = await fn();
    await db.query("commit");
    return r;
  } catch (e) {
    await db.query("rollback");
    throw e;
  }
}
