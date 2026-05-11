import express from 'express';
import {z} from 'zod';
import {getFirestore} from 'firebase-admin/firestore';
import {AiGateway} from '../ai/provider';
import {calculateNumerology} from '../numerology/engine';

type RequestLike = {body: unknown};
type ResponseLike = {json: (body: unknown) => void; status: (code: number) => ResponseLike};
type NextLike = (error?: unknown) => void;

const inputSchema = z.object({
  fullName: z.string().min(2).max(120),
  dateOfBirth: z.string().regex(/^\d{4}-\d{2}-\d{2}$/),
  mobileNumber: z.string().min(5).max(20),
  gender: z.string().optional(),
  partnerDateOfBirth: z.string().optional(),
  locale: z.string().default('en'),
});

export function createApi() {
  const api = express();
  api.use(express.json({limit: '1mb'}));

  api.get('/health', (_req: RequestLike, res: ResponseLike) => res.json({ok: true, service: 'astro-numina'}));

  api.post('/numerology/report', async (req: RequestLike, res: ResponseLike, next: NextLike) => {
    try {
      const input = inputSchema.parse(req.body);
      const profile = calculateNumerology(input);
      const templates = await getFirestore().collection('predictionTemplates')
        .where('locale', '==', input.locale)
        .limit(25).get();
      const templateText = templates.docs.map((doc: {data: () => {body?: string}}) => doc.data().body).join('\n') || 'Your numbers show opportunities for disciplined growth, aligned relationships, and mindful decisions.';
      const narrative = await new AiGateway().completeWithFallback({
        prompt: JSON.stringify(profile),
        locale: input.locale,
        fallback: templateText,
      });
      res.json({profile, narrative, generatedAt: new Date().toISOString()});
    } catch (error) { next(error); }
  });

  api.use((error: unknown, _req: RequestLike, res: ResponseLike, _next: NextLike) => {
    const message = error instanceof Error ? error.message : 'Unknown error';
    res.status(400).json({error: {message}});
  });
  return api;
}
