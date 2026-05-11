# Build and Deployment

## Android APK/AAB

```bash
flutter build apk --release --dart-define-from-file=.env
flutter build appbundle --release --dart-define-from-file=.env
```

Configure Play signing, application ID, app icon, and Firebase SHA-1/SHA-256 fingerprints before release.

## iOS IPA

```bash
flutter build ipa --release --dart-define-from-file=.env
```

Configure bundle identifier, Apple Developer team, APNs key for Firebase Messaging, and App Store Connect metadata.

## Backend deployment

```bash
cd functions
npm run build
firebase deploy --only functions
```

## Firestore deployment

```bash
firebase deploy --only firestore:rules,firestore:indexes
```

## Admin panel setup

Use `admin_panel/README.md` to scaffold a Firebase-hosted Flutter Web or React admin portal. Admin users need a Firebase custom claim: `{ "admin": true }`.
