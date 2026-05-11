# Optional Admin Panel

Recommended implementation: Flutter Web or React + Firebase Hosting.

Core screens:

1. Template Manager: CRUD prediction templates by locale, category, and number.
2. User Manager: view users, subscription tier, reports count, support status.
3. Analytics Dashboard: report generation, conversion, retention, notification opens.
4. Push Notifications: create daily prediction and lucky-time campaigns.
5. Language Manager: maintain labels and report copy for each locale.
6. API Key Manager: show provider status only; secrets belong in Secret Manager.
7. Feature Controls: free/premium limits, coupons, referrals, ads, subscriptions.

Security:

- Require Firebase Auth.
- Gate all admin routes on the custom claim `admin == true`.
- Keep write access protected by `firebase/firestore.rules`.
