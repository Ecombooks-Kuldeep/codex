export type AiRequest = { prompt: string; locale: string; fallback: string };
export interface AiProvider { complete(request: AiRequest): Promise<string>; }

export class MockAiProvider implements AiProvider {
  async complete(request: AiRequest): Promise<string> {
    return `${request.fallback}\n\nAI insight: Focus on one practical action today and revisit results in the evening.`;
  }
}

export class AiGateway {
  constructor(private readonly primary: AiProvider = new MockAiProvider()) {}
  async completeWithFallback(request: AiRequest): Promise<string> {
    try { return await this.primary.complete(request); }
    catch { return request.fallback; }
  }
}
