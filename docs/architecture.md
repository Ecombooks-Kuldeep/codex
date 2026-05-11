# Architecture

## Mobile architecture

The Flutter app uses clean architecture by feature:

- `presentation`: screens, widgets, controllers, UI state.
- `domain`: entities, repository contracts, use cases, deterministic numerology formulas.
- `data`: Firebase/API implementations, DTOs, offline cache adapters.
- `core`: design system, network client, logging, errors, reusable widgets.

Riverpod is selected because it scales from simple providers to async dependency graphs, supports testing, and avoids widget-tree coupling. GoRouter keeps route definitions declarative and deep-link ready.

## Backend architecture

Firebase Functions exposes an API-first backend. Firestore stores users, reports, configurable prediction templates, language packs, analytics events, and admin configuration. The prediction pipeline is:

1. Validate request payload with Zod.
2. Calculate deterministic numerology profile using `functions/src/numerology/engine.ts`.
3. Fetch matching Firestore templates by locale/category/number.
4. Send a provider-independent AI request through `AiGateway`.
5. Fall back to deterministic template copy if AI fails.
6. Return a report payload suitable for PDF generation and persistence.

## Future integrations

- Add new AI providers by implementing `AiProvider` without touching routes.
- Add ML scoring by inserting a scorer between the engine and template renderer.
- Add localization by creating documents in `languages/{locale}` and locale-specific `predictionTemplates`.
- Add admin web UI with Firebase Auth custom claims and the same Firestore collections.
