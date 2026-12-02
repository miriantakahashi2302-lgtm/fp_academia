import type { AiProvider, AiRequest, AiResult } from "../types";

/** Proveedor determinista para desarrollo y pruebas (sin costo ni red). */
export class MockProvider implements AiProvider {
  readonly name = "mock";
  readonly model = "mock-1";
  constructor(private responder: (req: AiRequest) => string = () => "[]") {}
  async complete(req: AiRequest): Promise<AiResult> {
    const text = this.responder(req);
    return { text, inputTokens: Math.ceil(JSON.stringify(req).length / 4), outputTokens: Math.ceil(text.length / 4), model: this.model, provider: this.name };
  }
}
