# Database Schema

## `users/{uid}`

```json
{
  "displayName": "string",
  "email": "string|null",
  "phoneNumber": "string|null",
  "authProviders": ["google", "phone", "anonymous"],
  "locale": "en",
  "subscriptionTier": "free|premium",
  "createdAt": "timestamp",
  "updatedAt": "timestamp"
}
```

## `users/{uid}/reports/{reportId}`

```json
{
  "type": "full|daily|monthly|yearly|compatibility|mobile",
  "inputHash": "string",
  "profile": {},
  "narrative": "string",
  "pdfUrl": "string|null",
  "createdAt": "timestamp",
  "expiresAt": "timestamp|null"
}
```

## `predictionTemplates/{templateId}`

```json
{
  "locale": "en",
  "category": "lifePath|destiny|missingNumber|mobile|career|relationship|health|finance|daily|monthly|yearly",
  "number": 1,
  "title": "string",
  "body": "string",
  "remedies": ["string"],
  "premium": false,
  "version": 1,
  "updatedAt": "timestamp"
}
```

## `adminConfig/{docId}`

Stores feature flags, AI provider settings, premium/free limits, notification copy, coupon rules, and referral rules. API keys should be stored in Firebase Functions config or Secret Manager, not directly in Firestore.
