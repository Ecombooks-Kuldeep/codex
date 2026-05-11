"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.createApi = createApi;
const express_1 = __importDefault(require("express"));
const zod_1 = require("zod");
const firestore_1 = require("firebase-admin/firestore");
const provider_1 = require("../ai/provider");
const engine_1 = require("../numerology/engine");
const inputSchema = zod_1.z.object({
    fullName: zod_1.z.string().min(2).max(120),
    dateOfBirth: zod_1.z.string().regex(/^\d{4}-\d{2}-\d{2}$/),
    mobileNumber: zod_1.z.string().min(5).max(20),
    gender: zod_1.z.string().optional(),
    partnerDateOfBirth: zod_1.z.string().optional(),
    locale: zod_1.z.string().default('en'),
});
function createApi() {
    const api = (0, express_1.default)();
    api.use(express_1.default.json({ limit: '1mb' }));
    api.get('/health', (_req, res) => res.json({ ok: true, service: 'astro-numina' }));
    api.post('/numerology/report', async (req, res, next) => {
        try {
            const input = inputSchema.parse(req.body);
            const profile = (0, engine_1.calculateNumerology)(input);
            const templates = await (0, firestore_1.getFirestore)().collection('predictionTemplates')
                .where('locale', '==', input.locale)
                .limit(25).get();
            const templateText = templates.docs.map((doc) => doc.data().body).join('\n') || 'Your numbers show opportunities for disciplined growth, aligned relationships, and mindful decisions.';
            const narrative = await new provider_1.AiGateway().completeWithFallback({
                prompt: JSON.stringify(profile),
                locale: input.locale,
                fallback: templateText,
            });
            res.json({ profile, narrative, generatedAt: new Date().toISOString() });
        }
        catch (error) {
            next(error);
        }
    });
    api.use((error, _req, res, _next) => {
        const message = error instanceof Error ? error.message : 'Unknown error';
        res.status(400).json({ error: { message } });
    });
    return api;
}
