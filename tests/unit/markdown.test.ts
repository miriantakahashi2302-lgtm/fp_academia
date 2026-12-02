import { describe, expect, it } from "vitest";
import { renderMarkdown } from "@/lib/content/markdown";

describe("renderMarkdown", () => {
  it("escapa HTML y scripts", () => {
    const html = renderMarkdown('<script>alert(1)</script> <img src=x onerror="a">');
    expect(html).not.toMatch(/<script|<img/);
    expect(html).toContain("&lt;script&gt;");
  });
  it("no permite enlaces javascript:", () => {
    expect(renderMarkdown("[x](javascript:alert(1))")).not.toMatch(/href/);
  });
  it("genera títulos, listas y negritas", () => {
    const html = renderMarkdown("## Título\n\n- uno\n- **dos**\n\n1. a\n2. b\n\nTexto *énfasis*.");
    expect(html).toContain("<h3>Título</h3>");
    expect(html).toContain("<ul>");
    expect(html).toContain("<strong>dos</strong>");
    expect(html).toContain("<ol>");
    expect(html).toContain("<em>énfasis</em>");
  });
});

describe("tablas", () => {
  it("renderiza tablas con encabezado y escapa celdas", () => {
    const html = renderMarkdown("| A | B |\n|---|---|\n| 1 | <b>x</b> |\n\nfin");
    expect(html).toContain("<table><thead><tr><th>A</th><th>B</th></tr></thead><tbody><tr><td>1</td><td>&lt;b&gt;x&lt;/b&gt;</td></tr></tbody></table>");
    expect(html).toContain("<p>fin</p>");
  });
});

describe("bloques de código", () => {
  it("preserva líneas y escapa HTML dentro del bloque", () => {
    const html = renderMarkdown("Antes\n```\n<leccion>\n- no es lista\n</leccion>\n```\nDespués");
    expect(html).toContain("<pre><code>&lt;leccion&gt;\n- no es lista\n&lt;/leccion&gt;</code></pre>");
    expect(html).not.toContain("<li>");
    expect(html).toContain("<p>Después</p>");
  });
});
