# Smart Payment Alert — Android starter

This is the first UI starter for the bilingual Flutter app.

## Included
- English / Urdu language toggle
- Personal / Business mode toggle
- Dashboard cards
- Easypaisa, JazzCash and bank account connection placeholders
- Safety notice explaining that live integrations are not yet enabled

## Important
This starter does **not** connect to real financial accounts and does not verify payments.
Never collect or store a wallet PIN, password, or OTP.
Real transaction alerts require official provider/bank APIs, contracts/authorization, and secure backend verification. Android notification/SMS access must be explicitly granted by the user and must comply with platform and provider rules.

## Build on a phone
1. Create a GitHub account in your mobile browser.
2. Create a new repository named `smart-payment-alert`.
3. Upload the files in this project, keeping their folder structure.
4. Open the repository's **Actions** tab.
5. Run the workflow named **Build Android APK** (or push a commit to `main`).
6. When the workflow finishes, open its run and download the `smart-payment-alert-debug-apk` artifact.
7. Install the APK on your Android phone. Android may ask you to allow installation from that browser/file manager.

For local development, install Flutter and Android SDK on a computer. The included GitHub Actions workflow builds the debug APK in the cloud.
