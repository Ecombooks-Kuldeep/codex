# Astro Numina — Numerology Predictions App

Astro Numina is a production-structured Flutter + Firebase starter for a premium numerology predictions application. It targets Android, iOS, and optional web admin workflows from a shared API-backed architecture.

## What is included

- Flutter clean architecture mobile app skeleton with Riverpod, GoRouter, Firebase Auth/Firestore/Messaging/Analytics/Crashlytics, PDF reports, offline-ready repositories, and premium UI theming.
- Modular numerology engine for Lo Shu Grid, Driver/Conductor, Kua, Life Path, Destiny, Soul Urge, Personality, Maturity, Personal Year, mobile number, missing/repeated numbers, planetary influence, and compatibility.
- Firebase Functions API with configurable Firestore prediction templates, provider-independent AI enrichment fallback, token-aware endpoints, and sample tests.
- Firestore schema, Firebase security rules, deployment guide, build guide, admin-panel plan, API integration guide, and roadmap.

## Repository layout

```text
lib/                     Flutter mobile app
  app/                   Routing and app bootstrap
  core/                  Theme, errors, network, logging, widgets, utilities
  features/              Feature modules using clean architecture
functions/               Firebase Functions backend/API
firebase/                Firestore rules, indexes, seed data
docs/                    Setup, architecture, API, deployment, roadmap
admin_panel/             Optional web admin setup guide
```

## Quick start

1. Install Flutter stable, Node.js 20+, Firebase CLI, Xcode, and Android Studio.
2. Create a Firebase project and enable Authentication providers: Google, Phone, and Anonymous.
3. Copy `.env.example` to `.env` and configure Firebase/AI provider placeholders.
4. Run `flutter pub get`.
5. Run `cd functions && npm install`.
6. Deploy rules/indexes with `firebase deploy --only firestore:rules,firestore:indexes`.
7. Seed templates using `firebase emulators:start --only firestore,functions` and the sample data in `firebase/seed-data.json`.
8. Run the app with `flutter run --dart-define-from-file=.env`.

Detailed instructions are in [`docs/setup.md`](docs/setup.md).
