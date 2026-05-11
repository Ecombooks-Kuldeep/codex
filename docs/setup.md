# Setup Guide

## Prerequisites

- Flutter stable 3.22+.
- Node.js 20+ and npm.
- Firebase CLI.
- Android Studio and Xcode for store builds.

## Firebase setup

1. Create a Firebase project.
2. Enable Authentication providers: Google, Phone, and Anonymous.
3. Create Cloud Firestore in production mode.
4. Add Android and iOS apps in Firebase console.
5. Run `flutterfire configure` to generate `lib/firebase_options.dart` for your project.
6. Deploy security rules and indexes:

```bash
firebase deploy --only firestore:rules,firestore:indexes
```

## Mobile setup

```bash
cp .env.example .env
flutter pub get
flutter run --dart-define-from-file=.env
```

## Backend setup

```bash
cd functions
npm install
npm run build
firebase deploy --only functions
```

## Free APIs and tools

- Firebase Authentication, Firestore, FCM, Analytics, and Crashlytics free tiers.
- Firebase Functions free monthly quota for early traffic.
- LibreTranslate-compatible endpoints can be added later for translation, but curated templates are recommended for prediction quality.
- Mock AI provider is included. Replace with any free-tier LLM provider by implementing the `AiProvider` interface.
- Flutter libraries: Riverpod, GoRouter, Dio, PDF/Printing, FL Chart, Lottie, Firebase packages.
