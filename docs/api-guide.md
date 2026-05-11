# API Integration Guide

## Health

`GET /health`

Response:

```json
{ "ok": true, "service": "astro-numina" }
```

## Generate report

`POST /numerology/report`

Request:

```json
{
  "fullName": "Aarav Sharma",
  "dateOfBirth": "1992-07-14",
  "mobileNumber": "9876543210",
  "gender": "male",
  "partnerDateOfBirth": "1994-01-20",
  "locale": "en"
}
```

Response contains deterministic `profile`, generated `narrative`, and `generatedAt` timestamp.

## Switching AI providers

Implement `AiProvider` in `functions/src/ai/provider.ts`, inject it into `AiGateway`, and store provider credentials in Firebase Secret Manager. The route already catches provider errors and returns fallback template text.
