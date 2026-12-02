import type { AiProvider } from "./types";
import { AnthropicProvider } from "./providers/anthropic";
import { OpenAiCompatibleProvider } from "./providers/openai-compatible";
import { MockProvider } from "./providers/mock";

export * from "./types";

/** Selecciona el proveedor según variables de entorno (AI_PROVIDER=anthropic|openai|mock). */
export function getAiProvider(): AiProvider {
  const provider = process.env.AI_PROVIDER ?? "mock";
  switch (provider) {
    case "anthropic":
      if (!process.env.ANTHROPIC_API_KEY) throw new Error("ANTHROPIC_API_KEY no configurada");
      return new AnthropicProvider(process.env.ANTHROPIC_API_KEY, process.env.AI_MODEL || undefined);
    case "openai":
      if (!process.env.OPENAI_API_KEY) throw new Error("OPENAI_API_KEY no configurada");
      return new OpenAiCompatibleProvider(process.env.OPENAI_API_KEY, process.env.AI_MODEL ?? "gpt-4o-mini", process.env.OPENAI_BASE_URL);
    default:
      return new MockProvider();
  }
}
