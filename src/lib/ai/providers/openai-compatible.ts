import type { AiProvider, AiRequest, AiResult } from "../types";

/** Cualquier API compatible con Chat Completions (OpenAI, Azure, Mistral, modelos locales). */
export class OpenAiCompatibleProvider implements AiProvider {
  readonly name = "openai-compatible";
  constructor(private apiKey: string, readonly model: string, private baseUrl = "https://api.openai.com/v1") {}

  async complete(req: AiRequest): Promise<AiResult> {
    const res = await fetch(`${this.baseUrl.replace(/\/$/, "")}/chat/completions`, {
      method: "POST",
      headers: { "content-type": "application/json", authorization: `Bearer ${this.apiKey}` },
      body: JSON.stringify({
        model: this.model,
        max_tokens: req.maxTokens,
        temperature: req.temperature ?? 0.3,
        messages: [{ role: "system", content: req.system }, ...req.messages],
      }),
    });
    if (!res.ok) throw new Error(`Proveedor IA respondió ${res.status}`);
    const data = (await res.json()) as {
      choices: { message: { content: string } }[];
      usage: { prompt_tokens: number; completion_tokens: number };
      model: string;
    };
    return {
      text: data.choices[0]?.message.content ?? "",
      inputTokens: data.usage.prompt_tokens,
      outputTokens: data.usage.completion_tokens,
      model: data.model,
      provider: this.name,
    };
  }
}
