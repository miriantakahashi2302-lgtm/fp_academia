import type { AiProvider, AiRequest, AiResult } from "../types";

/** Proveedor Anthropic (Messages API) vía fetch, sin SDK adicional. */
export class AnthropicProvider implements AiProvider {
  readonly name = "anthropic";
  constructor(private apiKey: string, readonly model = "claude-sonnet-5-5") {}

  async complete(req: AiRequest): Promise<AiResult> {
    const res = await fetch("https://api.anthropic.com/v1/messages", {
      method: "POST",
      headers: { "content-type": "application/json", "x-api-key": this.apiKey, "anthropic-version": "2023-06-01" },
      body: JSON.stringify({
        model: this.model,
        max_tokens: req.maxTokens,
        temperature: req.temperature ?? 0.3,
        system: req.system,
        messages: req.messages,
      }),
    });
    if (!res.ok) throw new Error(`Proveedor IA respondió ${res.status}`);
    const data = (await res.json()) as {
      content: { type: string; text?: string }[];
      usage: { input_tokens: number; output_tokens: number };
      model: string;
    };
    return {
      text: data.content.filter((b) => b.type === "text").map((b) => b.text).join(""),
      inputTokens: data.usage.input_tokens,
      outputTokens: data.usage.output_tokens,
      model: data.model,
      provider: this.name,
    };
  }
}
