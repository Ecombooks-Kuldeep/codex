"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.AiGateway = exports.MockAiProvider = void 0;
class MockAiProvider {
    async complete(request) {
        return `${request.fallback}\n\nAI insight: Focus on one practical action today and revisit results in the evening.`;
    }
}
exports.MockAiProvider = MockAiProvider;
class AiGateway {
    primary;
    constructor(primary = new MockAiProvider()) {
        this.primary = primary;
    }
    async completeWithFallback(request) {
        try {
            return await this.primary.complete(request);
        }
        catch {
            return request.fallback;
        }
    }
}
exports.AiGateway = AiGateway;
