/**
 * Recorrido de punta a punta contra la app real + Supabase (local o de pruebas) con datos de scripts/seed-demo.ts.
 * Uso: BASE_URL=http://localhost:3100 KEYS_JSON=/ruta/claves.json node tests/e2e/recorrido.e2e.mjs
 * KEYS_JSON: {question_id: correct_option} exportado de question_keys (solo para pruebas).
 */
import { createRequire } from "node:module";
const { chromium } = createRequire(import.meta.url)("playwright"); // Playwright preinstalado o como dependencia
import { mkdirSync, readFileSync, writeFileSync } from "node:fs";

const BASE = process.env.BASE_URL ?? "http://localhost:3100";
const PASS = process.env.DEMO_PASSWORD ?? "Demo-2026!";
const KEYS = JSON.parse(readFileSync(process.env.KEYS_JSON, "utf8"));
const OUT = process.env.SHOTS_DIR ?? "docs/capturas/e2e";
const LEARNER_DOC = "7777777"; // funcionario creado sin correo en el paso 2
mkdirSync(OUT, { recursive: true });
const results = [];
const ok = (name, detail = "") => { results.push({ ok: true, name, detail }); console.log("✓", name, detail); };
const fail = (name, e) => { results.push({ ok: false, name, detail: String(e?.message ?? e) }); console.log("✗", name, e?.message ?? e); };
async function step(name, fn) { try { const d = await fn(); ok(name, d ?? ""); } catch (e) { fail(name, e); } }

const browser = await chromium.launch();
const ctxFor = () => browser.newContext({ viewport: { width: 1360, height: 900 }, deviceScaleFactor: 2, acceptDownloads: true, locale: "es-PY" });
const shot = (page, n) => page.screenshot({ path: `${OUT}/${n}.png`, fullPage: true });

async function loginEmail(page, slug, email) {
  await page.goto(`${BASE}/empresa/${slug}/acceso`);
  await page.locator("#email").fill(email);
  await page.locator("#password").fill(PASS);
  await page.getByRole("button", { name: "Ingresar", exact: true }).click();
  await page.waitForURL(new RegExp(`/empresa/${slug}$`), { timeout: 20000 });
}

// 1. Portada pública
{
  const ctx = await ctxFor(); const page = await ctx.newPage();
  await step("Portada muestra planes en guaraníes desde la base", async () => {
    await page.goto(BASE); const txt = await page.textContent("body");
    const m = txt.match(/Gs\.\s?\d{1,3}(\.\d{3})+/g); if (!m) throw new Error("no se ve ningún precio en guaraníes");
    await shot(page, "01-portada");
    return m.slice(0, 3).join(", ");
  });
  await ctx.close();
}

// 2. Administrador de empresa
{
  const ctx = await ctxFor(); const page = await ctx.newPage();
  await step("Administrador inicia sesión y ve el panel de indicadores", async () => {
    await loginEmail(page, "industrias-demo", "admin@industrias.demo");
    await page.getByRole("heading", { name: "Panel de indicadores" }).waitFor();
    const body = await page.textContent("body");
    for (const t of ["Cumplimiento general", "Ranking de cursos", "Cumplimiento por colaborador", "Excel para reportes de ventas"]) if (!body.includes(t)) throw new Error("falta: " + t);
    await shot(page, "02-panel-empresa");
  });
  await step("Alta de funcionario sin correo genera código de acceso", async () => {
    await page.goto(`${BASE}/empresa/industrias-demo/funcionarios`);
    await page.locator("#internal_code").fill("E-099"); await page.locator("#document_id").fill("7777777");
    await page.locator("#first_name").fill("Diego"); await page.locator("#last_name").fill("Prueba");
    await page.locator("#sector").fill("Ventas");
    await page.getByRole("button", { name: "Crear funcionario" }).click();
    await page.getByText("Código de acceso (se muestra una sola vez)").waitFor({ timeout: 15000 });
    const code = (await page.locator("strong.font-mono").textContent()).trim();
    await shot(page, "03-alta-funcionario");
    writeFileSync(`${OUT}/.diego-code`, code);
    return `código de ${code.length} caracteres`;
  });
  await step("Asignación por sector con regla automática", async () => {
    await page.goto(`${BASE}/empresa/industrias-demo/asignaciones`);
    await page.locator('select[name="course_id"]').selectOption({ label: "CS-002 · Prevención de phishing e ingeniería social" });
    await page.locator('select[name="target"]').selectOption("sector");
    await page.locator('select[name="target_id"]').selectOption({ label: "Ventas" });
    await page.getByRole("button", { name: "Asignar" }).click();
    await page.getByText(/asignaciones creadas/).waitFor({ timeout: 15000 });
    return await page.getByText(/asignaciones creadas/).textContent();
  });
  await step("Informe de cumplimiento y exportación CSV", async () => {
    await page.goto(`${BASE}/empresa/industrias-demo/informes`);
    await page.getByText("Cumplimiento general").waitFor();
    const r = await page.request.get(`${BASE}/empresa/industrias-demo/informes/exportar`);
    const csv = await r.text(); if (!csv.includes("codigo_interno") || csv.split("\n").length < 5) throw new Error("CSV vacío");
    return `${csv.split("\n").length - 1} filas`;
  });
  await ctx.close();
}

// 3. Funcionaria sin correo: documento + código, curso completo y certificado
let certCode = null;
{
  const ctx = await ctxFor(); const page = await ctx.newPage();
  await step("Funcionario sin correo ingresa con documento y el código recién generado", async () => {
    await page.goto(`${BASE}/empresa/industrias-demo/acceso`);
    await page.locator("#document").fill(LEARNER_DOC); await page.locator("#code").fill(readFileSync(`${OUT}/.diego-code`, "utf8"));
    await page.getByRole("button", { name: "Ingresar con documento" }).click();
    await page.waitForURL(/\/empresa\/industrias-demo$/, { timeout: 20000 });
    await page.getByText("Mis capacitaciones pendientes").waitFor();
    await shot(page, "04-panel-funcionaria");
  });
  let courseUrl = "";
  await step("Completa todas las lecciones de CS-002 (asignado por la regla de sector)", async () => {
    await page.getByRole("link", { name: /CS-002/ }).first().click();
    await page.waitForURL(/\/curso\//); courseUrl = page.url().split("?")[0];
    await page.getByRole("link", { name: "Comenzar" }).click();
    await page.waitForURL(/leccion=/);
    const hrefs = await page.locator('aside a[href*="leccion="]').evaluateAll((as) => as.map((a) => a.getAttribute("href")));
    let n = 0;
    for (const h of hrefs) {
      await page.goto(BASE + h);
      const btn = page.getByRole("button", { name: /Marcar como completada/ });
      if (await btn.count()) {
        await btn.click(); n++;
        await page.waitForURL((u) => !u.toString().endsWith(h.split("leccion=")[1]), { timeout: 15000 });
      }
    }
    await page.goto(courseUrl);
    await page.getByText(/· 100%/).first().waitFor({ timeout: 10000 });
    await page.goto(BASE + hrefs[1]);
    await shot(page, "05-leccion");
    return `${n} de ${hrefs.length} lecciones marcadas`;
  });
  const answerQuiz = async (correct) => {
    await page.locator("fieldset").first().waitFor();
    const fields = page.locator("fieldset");
    const count = await fields.count();
    for (let i = 0; i < count; i++) {
      const radios = fields.nth(i).locator('input[type="radio"]');
      const name = await radios.first().getAttribute("name");
      if (KEYS[name] === undefined) throw new Error("sin clave para " + name);
      const idx = correct ? KEYS[name] : (KEYS[name] + 1) % (await radios.count());
      await radios.nth(idx).check();
    }
    await page.getByRole("button", { name: "Enviar respuestas" }).click();
    await page.getByText(/Aprobado|No aprobado/).first().waitFor({ timeout: 15000 });
    return await page.getByText(/— \d+\/100/).textContent();
  };
  const moduleLinks = async () => {
    await page.goto(courseUrl);
    return page.getByRole("link", { name: /Evaluación del módulo/ }).evaluateAll((as) => as.map((a) => a.getAttribute("href")));
  };
  await step("Un intento fallido no revela respuestas correctas", async () => {
    const [first] = await moduleLinks();
    await page.goto(BASE + first);
    const res = await answerQuiz(false);
    if (!/No aprobado/.test(await page.textContent("body"))) throw new Error("debía reprobar");
    if ((await page.locator("label.bg-emerald-50").count()) > 0) throw new Error("reveló respuestas correctas");
    return res.trim();
  });
  await step("Aprueba las evaluaciones de todos los módulos", async () => {
    const links = await moduleLinks();
    for (const h of links) { await page.goto(BASE + h); await answerQuiz(true); }
    return `${links.length} módulos`;
  });
  await step("Aprueba la evaluación final y se emite el certificado", async () => {
    await page.goto(courseUrl);
    const href = await page.getByRole("link", { name: /Evaluación final/ }).getAttribute("href");
    await page.goto(BASE + href);
    await answerQuiz(true);
    await shot(page, "06-final-aprobada");
    const t = await page.getByText(/Se emitió su certificado/).textContent();
    certCode = t.match(/código ([0-9A-F]{16})/)[1];
    return certCode;
  });
  await step("Descarga el certificado en PDF desde Mis cursos", async () => {
    await page.goto(`${BASE}/empresa/industrias-demo/mis-cursos`);
    await shot(page, "07-mis-cursos");
    const href = await page.getByRole("link", { name: "Descargar PDF" }).first().getAttribute("href");
    const r = await page.request.get(BASE + href);
    const b = await r.body(); if (b.subarray(0, 5).toString() !== "%PDF-") throw new Error("no es PDF");
    writeFileSync(`${OUT}/certificado-real.pdf`, b);
    return `${Math.round(b.length / 1024)} KB`;
  });
  await ctx.close();
}

// 4. Verificación pública
{
  const ctx = await ctxFor(); const page = await ctx.newPage();
  await step("Verificación pública del certificado por QR", async () => {
    await page.goto(`${BASE}/verificar/${certCode}`);
    await page.getByText("Certificado vigente").waitFor();
    await shot(page, "08-verificacion");
  });
  await ctx.close();
}

// 5. Supervisor: solo su equipo
{
  const ctx = await ctxFor(); const page = await ctx.newPage();
  await step("Supervisora ve solo a su equipo", async () => {
    await loginEmail(page, "industrias-demo", "supervisor@industrias.demo");
    const body = await page.textContent("body");
    if (!body.includes("Su equipo")) throw new Error("no muestra alcance de equipo");
    if (body.includes("Cáceres") || body.includes("Ortiz")) throw new Error("ve funcionarios fuera de su equipo");
    if (!body.includes("Benítez")) throw new Error("no ve a su colaborador");
  });
  await ctx.close();
}

// 6. Aislamiento entre empresas
{
  const ctx = await ctxFor(); const page = await ctx.newPage();
  await step("Administrador de otra empresa no accede a Industrias Demo (404)", async () => {
    await loginEmail(page, "comercial-ejemplo", "admin@comercial.demo");
    const r = await page.goto(`${BASE}/empresa/industrias-demo/funcionarios`);
    if (r.status() !== 404) throw new Error("estado " + r.status());
    const r2 = await page.request.get(`${BASE}/empresa/industrias-demo/informes/exportar`);
    if (r2.status() !== 404) throw new Error("exportación estado " + r2.status());
  });
  await ctx.close();
}

// 7. Superadministrador
{
  const ctx = await ctxFor(); const page = await ctx.newPage();
  await step("Superadministrador ve clientes, registra un pago y edita un plan", async () => {
    await page.goto(`${BASE}/login`);
    await page.locator("#email").fill("superadmin@fusion.demo"); await page.locator("#password").fill(PASS);
    await page.getByRole("button", { name: "Ingresar", exact: true }).click();
    await page.waitForURL(/mis-empresas|admin/, { timeout: 20000 });
    await page.goto(`${BASE}/admin`);
    await page.getByText("Ingreso mensual recurrente").waitFor();
    await shot(page, "09-consola-clientes");
    await page.getByRole("link", { name: "Industrias Demo" }).click();
    await page.getByRole("heading", { name: "Registrar pago" }).waitFor();
    await page.locator('input[name="reference"]').fill("TRX-E2E-001");
    await page.getByRole("button", { name: "Registrar pago y extender vigencia" }).click();
    await page.getByText(/Pago registrado\. Vigente hasta/).waitFor({ timeout: 15000 });
    const msg = await page.getByText(/Pago registrado\. Vigente hasta/).textContent();
    const [d, m, y] = msg.match(/(\d{1,2})\/(\d{1,2})\/(\d{4})/).slice(1).map(Number);
    const expected = `${y}-${String(m).padStart(2, "0")}-${String(d).padStart(2, "0")}`;
    await page.waitForFunction((v) => document.querySelector('input[name="current_period_end"]')?.value === v, expected, { timeout: 10000 })
      .catch(async () => { throw new Error(`el formulario muestra ${await page.locator('input[name="current_period_end"]').inputValue()} y la vigencia es ${expected}`); });
    await shot(page, "10-ficha-cliente");
    await page.goto(`${BASE}/admin/planes`);
    await page.locator("summary", { hasText: "Esencial" }).click();
    const form = page.locator("details[open] form");
    await form.locator('input[name="price_monthly"]').fill("390000");
    await form.getByRole("button", { name: "Guardar cambios" }).click();
    await page.getByText("Plan actualizado.").waitFor({ timeout: 15000 });
    await shot(page, "11-planes");
  });
  await ctx.close();
}

await browser.close();
writeFileSync(`${OUT}/resultado.json`, JSON.stringify(results, null, 2));
const failed = results.filter((r) => !r.ok).length;
console.log(`\n${results.length - failed} de ${results.length} pasos correctos`);
process.exit(failed ? 1 : 0);
