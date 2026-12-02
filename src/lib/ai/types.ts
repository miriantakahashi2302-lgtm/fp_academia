export type AiMessage = { role: "user" | "assistant"; content: string };

export type AiRequest = {
  system: string;
  messages: AiMessage[];
  maxTokens: number;
  temperature?: number;
};

export type AiResult = { text: string; inputTokens: number; outputTokens: number; model: string; provider: string };

/** Contrato común para cualquier proveedor de IA (independencia de proveedor). */
export interface AiProvider {
  readonly name: string;
  readonly model: string;
  complete(req: AiRequest): Promise<AiResult>;
}
