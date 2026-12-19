# HealthHub Flutter App

HealthHub is a role-based healthcare mobile app built with Flutter.

Current features:

- Authentication: signup, mandatory profile setup, login, forgot password with OTP, session restore, and logout.
- Self signup is available only for Doctor and Patient. Admin accounts are managed separately.
- Shared navigation: drawer, bottom navigation, and patient AI center button.
- Patient dashboard with health readiness, upcoming visit, AI symptom triage, and doctor matches.
- Doctor and Admin shells with placeholder pages for future features.
- English and Urdu (RTL) support.
- Light and dark themes.
- Fully offline mock mode for local development.

---

## 1. Requirements

Install these before starting:

1. **Flutter SDK** (stable channel). This project needs Dart `3.13.5` or newer.
2. **Git** (optional, only if you clone the repository).
3. **A code editor**: VS Code (recommended), Android Studio, or IntelliJ IDEA.
4. **A target device**:
   - Android emulator or real Android phone.
   - iOS simulator or real iPhone (macOS only).
   - macOS desktop app.
   - Chrome browser (web).

Check Flutter installation:

```bash
flutter --version
flutter doctor
```

If `flutter` is not found, add the Flutter `bin` folder to your system `PATH`, then restart the terminal.

---

## 2. First Time Setup

Open the project folder in terminal:

```bash
cd healthhub.flutter.UI
```

Install packages:

```bash
flutter pub get
```

Generate localization files:

```bash
flutter gen-l10n
```

Check that a device is ready:

```bash
flutter devices
```

If you are using Android, accept licenses once:

```bash
flutter doctor --android-licenses
```

---

## 3. Run the App (Mock Mode)

Mock mode works without a backend and is the default for development.

```bash
flutter run --dart-define-from-file=env/dev.env
```

Select a device if Flutter asks.

### Run from VS Code

1. Open the project in VS Code.
2. Open the Run and Debug panel.
3. Select **HealthHub Dev**.
4. Press **F5**.

The launch configuration is in `.vscode/launch.json`.

---

## 4. Demo Accounts

Use these accounts in mock mode:

| Role | Email | Phone | Password |
| --- | --- | --- | --- |
| Patient | `patient@demo.com` | `03001234567` | `Demo@1234` |
| Doctor | `doctor@demo.com` | `03009876543` | `Demo@1234` |
| Admin | `admin@demo.com` | `03005555555` | `Demo@1234` |

What you can test:

- **Patient login**: opens the patient dashboard.
- **Doctor login**: opens the doctor placeholder shell.
- **Admin login**: opens the admin placeholder shell.
- **Signup**: choose Doctor or Patient, create an account, complete profile setup, then open the dashboard.
- **Admin signup is not allowed**.
- **Forgot password**: enter email or phone, use the OTP shown in mock mode, set a new password, then login.
- **Language**: use the `English` / `اردو` button on Login, Signup, or Profile.
- **Logout**: open the drawer or Profile tab and tap Logout.

Mock accounts and signup data are saved on the device. Clear app data or reinstall the app to reset them.

---

## 5. Project Structure

```text
lib/
  main.dart                 App bootstrap, providers, MaterialApp, SessionGate
  core/
    api_client.dart         Dio client with token refresh
    errors/                 App error types and messages
    localization/           Locale state and saved language
    security/               Role permission service
    storage/                Secure storage abstractions
    theme/                  Colors, spacing, text styles, light/dark themes
    utils/                  Validators, formatters, label helpers
    widgets/                Shared buttons, fields, drawer, bottom nav, shell
  features/
    auth/                   Auth models, APIs, ViewModels, screens, widgets
    dashboard/              Patient dashboard models, APIs, ViewModel, screens, widgets
    doctor/                 Doctor shell and placeholder pages
    admin/                  Admin shell and placeholder pages
    shell/                  Shared role drawer builder
  l10n/
    app_en.arb              English strings
    app_ur.arb              Urdu strings
    generated/              Generated localization classes
assets/
  fonts/                    Bundled app fonts
env/
  dev.env                   Development config (mock mode)
  prod.env                  Production config (remote mode)
test/                       Unit and widget tests
```

Architecture rules used in this project:

- Feature-first MVVM with `provider` and `ChangeNotifier`.
- Views contain UI only. Screens compose widgets and feature widgets live in separate files.
- ViewModels do not use `BuildContext`.
- API code is behind contracts (`AuthApi`, `DashboardApi`) so mock data can be replaced by real backend calls.
- App setup is inside `lib/main.dart`. There is no separate `app.dart`.
- UI text is in ARB files, not hardcoded in screens or widgets.

---

## 6. Switching to a Real Backend

Environment files:

- `env/dev.env`: mock auth and mock dashboard.
- `env/prod.env`: remote auth and remote dashboard.

Available `--dart-define` keys:

| Key | Values | Default |
| --- | --- | --- |
| `AUTH_SOURCE` | `mock`, `remote` | `mock` |
| `DASHBOARD_SOURCE` | `mock`, `remote` | `mock` |
| `API_BASE_URL` | Backend base URL | Set in env file |

Run production config:

```bash
flutter run --dart-define-from-file=env/prod.env
```

Before using remote mode:

1. Update `API_BASE_URL` in `env/prod.env`.
2. Update endpoint paths in `AuthEndpoints` in `lib/features/auth/data/remote_auth_api.dart`.
3. Update endpoint paths in `DashboardEndpoints` in `lib/features/dashboard/data/remote_dashboard_api.dart`.
4. Set `AUTH_SOURCE=remote` and `DASHBOARD_SOURCE=remote` in the env file.

The remote backend is developed separately. Mock accounts are not available in remote mode.

---

## 7. Change Language or Add Text

1. Open `lib/l10n/app_en.arb` for English.
2. Open `lib/l10n/app_ur.arb` for Urdu.
3. Add the same key in both files.
4. Run:

```bash
flutter gen-l10n
```

5. Use the new text with `AppLocalizations.of(context).yourKey`.

Do not write user-facing text directly inside screens or widgets.

---

## 8. Tests and Code Checks

Run all checks before committing:

```bash
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

To fix formatting automatically:

```bash
dart format lib test
```

Current tests cover:

- Validators and input formatters.
- Mock auth: demo login, signup, profile completion, duplicate checks, role restrictions, OTP reset, session restore, and logout.
- Patient dashboard ViewModel and mock dashboard API.
- Widget flows: login to patient dashboard, Urdu RTL toggle, doctor signup and mandatory profile setup.

---

## 9. Common Problems and Fixes

| Problem | Fix |
| --- | --- |
| `flutter: command not found` | Add Flutter `bin` folder to `PATH`, then reopen terminal. |
| Packages or imports missing | Run `flutter pub get`. |
| `AppLocalizations` missing or l10n error | Run `flutter gen-l10n`. |
| No device found | Run `flutter doctor`, start an emulator/simulator, or connect a phone with USB debugging. |
| Android license error | Run `flutter doctor --android-licenses` and accept all. |
| Build errors after package or config change | Run `flutter clean`, then `flutter pub get`, then `flutter gen-l10n`. |
| Demo login fails | Use password `Demo@1234` exactly. |
| Mock data looks wrong or duplicated | Clear app data or uninstall/reinstall the app. |
| Wrong language appears | Toggle language from Login/Signup/Profile. Saved language is restored on next launch. |

---

## 10. Important Notes

- On macOS, secure storage uses legacy Keychain mode (`usesDataProtectionKeychain: false`) so the app runs without Keychain Sharing provisioning.
- Android `minSdk` uses Flutter default `24`, which is required by `flutter_secure_storage`.
- Do not commit `.dart_tool/`, `build/`, IDE files, or local signing files. They are listed in `.gitignore`.
- Keep `env/dev.env` and `env/prod.env` in the repo. Do not put real secrets or private keys in them.
