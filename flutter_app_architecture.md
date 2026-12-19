# Flutter App Architecture Guide

A practical, reusable reference for building maintainable Flutter applications.

This guide is project independent. It describes a stack and a set of decisions that can be applied to any new Flutter app, then adapted as the project grows.

Stack assumptions:

- Flutter 3.x, Dart 3.x
- State management: `provider` with `ChangeNotifier`
- Navigation: Navigator 1.0 (imperative `push` / `pop`)
- Networking: `dio`
- Localization: `flutter_localizations` with ARB files
- Targets: iOS and Android

If a project uses Riverpod, BLoC, or go_router, keep the principles and folder rules, then swap the tool specific sections.

---

## 1. How to use this guide

- Read sections 2 to 6 before writing the first feature.
- Use section 21 as a checklist for every new feature.
- Use section 15 before any security or penetration test.
- Copy the patterns, not the exact file names, when a project differs.
- Keep the decision log (section 22) updated when a decision changes.

---

## 2. Core principles

1. **Consistency beats perfection.** A simple structure used everywhere is better than a perfect structure used partially.
2. **Feature first, layer second.** Group code by feature, then by role inside the feature.
3. **One screen, one ViewModel.** Avoid giant shared ViewModels.
4. **UI never talks to the network.** Screens call ViewModels, ViewModels call APIs.
5. **ViewModels never touch `BuildContext`.** They hold state and logic only.
6. **Client checks are UX, server checks are security.** Never trust the client for authorization.
7. **Default deny.** No permission means no access, not open access.
8. **Fewer dependencies, fewer risks.** Every package is a maintenance and security cost.
9. **Design for RTL and accessibility from day one.** Retrofitting is expensive.
10. **Secure by default.** Tokens in secure storage, HTTPS only, no secrets in code, no sensitive logs.

---

## 3. Architecture at a glance

Recommended pattern: **Feature-first MVVM**.

These two ideas are independent and work together:

- **Feature-first** decides where files live.
- **MVVM** decides what each file does.

| Role | Responsibility | Typical file |
|---|---|---|
| View | Renders UI, handles user input | `login_screen.dart` |
| ViewModel | State, validation, calls API, notifies UI | `login_viewmodel.dart` |
| Model | Data shape returned by the API | `user_model.dart` |
| API | HTTP calls for one feature | `auth_api.dart` |
| Core | Shared infrastructure and widgets | `core/...` |

Data flow:

```
View -> ViewModel -> Api -> Dio -> Backend
         ^                       |
         |______ response _______|
```

Why this pattern:

- Easy for new developers to follow.
- Each feature can be built in parallel.
- Testing a ViewModel is plain Dart, no widgets needed.
- Permissions and security logic have clear places to live.
- Refactoring one feature does not touch the rest of the app.

Alternatives and why they were not chosen as the default:

| Option | Strength | Weakness for large apps |
|---|---|---|
| MVC / `setState` only | Simple | Logic spreads into widgets, hard to test |
| MVVM + Provider | Balanced | Needs discipline for provider scope |
| Full Clean Architecture | Very testable | Too much boilerplate for small teams |
| BLoC | Strong conventions | More code for simple screens |
| Riverpod | Modern and safe | Different learning curve |

Full Clean Architecture is not forbidden. Add a `domain` layer only when business rules become complex enough to justify it.

---

## 4. Folder structure

Recommended base layout:

```
lib/
  main.dart

  core/
    api_client.dart
    errors/
      app_exception.dart
    navigation/
      app_navigator.dart
      no_access_screen.dart
    security/
      permissions.dart
      permission_service.dart
      permission_gate.dart
    storage/
      secure_cookie_storage.dart
      secure_token_storage.dart
    theme/
      app_theme.dart
    widgets/
      app_button.dart
      app_text_field.dart
      app_bottom_nav.dart
    utils/

  features/
    auth/
      auth_api.dart
      models/
      screens/
      viewmodels/
      widgets/
    home/
      home_api.dart
      models/
      screens/
      viewmodels/
      widgets/

  l10n/
    app_en.arb
    app_ur.arb
```

### Core vs features

- `core` contains code used by more than one feature, or infrastructure.
- `features` contains product behavior.
- A widget used by two or more features goes to `core/widgets`.
- A widget used by one feature stays in that feature's `widgets` folder.

### Feature or just a screen

- If it has its own ViewModel or API, make it a feature.
- If it is static UI only, for example About Us, it can live as a screen inside a related feature.

Example: About Us opened from Settings.

```
features/settings/screens/about_us_screen.dart
```

### Small vs large feature

Start flat inside a feature. Split into subfolders when the feature has more than four or five files.

Small feature:

```
features/home/
  home_screen.dart
  home_viewmodel.dart
  home_api.dart
  home_model.dart
```

Large feature:

```
features/auth/
  auth_api.dart
  models/
  screens/
  viewmodels/
  widgets/
```

Avoid creating empty folders in advance. Create a folder when the first file needs it.

---

## 5. Naming conventions

| Type | Convention | Example |
|---|---|---|
| Screen | `<Name>Screen` | `LoginScreen` |
| ViewModel | `<Name>ViewModel` | `LoginViewModel` |
| Model | `<Name>Model` | `UserModel` |
| API | `<feature>_api.dart` | `auth_api.dart` |
| Shared widget | `App<Name>` | `AppButton` |
| Feature widget | `<Feature><Name>` | `InvoiceCard` |
| Permission | `feature.action` | `payment.approve` |
| Route argument | `<Name>Args` | `InvoiceDetailArgs` |

Rules:

- Use `snake_case` for file names.
- Use `PascalCase` for classes.
- Avoid generic names like `Utils`, `Helper`, `Manager` without a clear scope.
- Prefer one public widget per file.

---

## 6. MVVM with Provider

### ViewModel basics

```dart
class LoginViewModel extends ChangeNotifier {
  LoginViewModel({required this.authApi});

  final AuthApi authApi;

  bool loading = false;
  String? error;

  Future<bool> login(String identifier, String password) async {
    loading = true;
    error = null;
    notifyListeners();

    try {
      await authApi.login(identifier, password);
      return true;
    } catch (e) {
      error = 'Login failed';
      return false;
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
```

### Provider scope

App level state, shared across screens:

```dart
ChangeNotifierProvider(create: (_) => SessionViewModel())
```

Screen level state, disposed when the screen closes:

```dart
class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => LoginViewModel(authApi: ctx.read<AuthApi>()),
      child: const _LoginView(),
    );
  }
}
```

### `watch` vs `read`

| Situation | Use |
|---|---|
| UI needs to rebuild on change | `context.watch<T>()` |
| Callback or button handler | `context.read<T>()` |
| Fine grained rebuild | `Selector` |

### Rules

- Never create a provider inside `build`.
- Never store `BuildContext` in a ViewModel.
- Never call `notifyListeners()` after dispose.
- Avoid many `notifyListeners()` calls in one frame.
- Prefer small ViewModels over one app wide ViewModel.
- Keep API calls out of widgets.
- Use immutable state objects when state has many fields.

---

## 7. Navigation with Navigator 1.0

Use direct navigation. It is explicit and easy to search.

```dart
Navigator.push(
  context,
  MaterialPageRoute(builder: (_) => const HomeScreen()),
);

Navigator.pushReplacement(
  context,
  MaterialPageRoute(builder: (_) => const HomeScreen()),
);

Navigator.pop(context);
```

### Pass typed arguments

```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => InvoiceDetailScreen(id: invoiceId),
  ),
);
```

Avoid maps of untyped arguments.

### Protected navigation

Wrap pushes in a helper so permission checks are not duplicated.

```dart
class AppNavigator {
  static Future<void> push(
    BuildContext context,
    Widget screen, {
    String? permission,
  }) {
    final allowed = permission == null ||
        context.read<PermissionService>().can(permission);

    if (!allowed) {
      return Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const NoAccessScreen()),
      );
    }

    return Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }
}
```

### Bottom tabs

- Use `IndexedStack` when tabs keep their widget state and share one back stack.
- Use one nested `Navigator` per tab when each tab needs its own back stack.

### Back handling

- Android hardware back and iOS swipe back work with `MaterialPageRoute`.
- Use `PopScope` for unsaved changes or confirmation dialogs.

### Deep links

Add deep links only when required. Validate the host, path, and parameters, then translate them into normal navigation calls. Never navigate from an unvalidated URL.

---

## 8. Networking with Dio

### One client for the app

Every feature talks to the backend through one `ApiClient`.

```dart
class ApiClient {
  ApiClient._() {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        headers: const {'Accept': 'application/json'},
      ),
    );
  }

  static final ApiClient instance = ApiClient._();

  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.example.com',
  );

  late final Dio _dio;
  Dio get client => _dio;
}
```

### Environment configuration

Do not hardcode per environment URLs in source logic. Pass configuration at
build time and read it with `String.fromEnvironment`.

Single value:

```bash
flutter run --dart-define=API_BASE_URL=https://staging.example.com/api
```

Many values from a file (recommended). Flutter accepts `.json` or `.env`, and
`.env` supports `#` comments:

```
env/
  dev.env
  prod.env
```

`env/dev.env`:

```
APP_ENV=dev
# Empty means: use the automatic emulator/simulator host.
API_BASE_URL=
```

```bash
flutter run --dart-define-from-file=env/dev.env
```

Precedence: `--dart-define` wins over `--dart-define-from-file`. Values are
compiled into the app, so a change needs a restart, not a hot reload. Never put
secrets in these files; they can be extracted from the binary.

Keep one file as the only place to edit an IP or URL, and point every tool at
it:

| Tool | Where |
|---|---|
| Terminal | `flutter run --dart-define-from-file=env/dev.env` |
| VS Code | `.vscode/launch.json`, `toolArgs: ["--dart-define-from-file=env/dev.env"]` |
| Android Studio | Run configuration, Additional run args |
| CI | The same flag on `flutter build` |

If the flag is forgotten, fall back to safe defaults in code (see the next
section) so local runs keep working.

Add flavors or CI variables for dev, staging, and production.

### Local development host mapping

On a simulator or emulator, `localhost` is not always your machine.

| Target | Host to use |
|---|---|
| iOS simulator | `localhost` |
| Android emulator (AVD) | `10.0.2.2` |
| Genymotion | `10.0.3.2` |
| Real device on Wi-Fi | Your machine's LAN IP |

Choose a sensible default per platform, and still allow a `API_BASE_URL` override for real devices:

```dart
static String get baseUrl {
  const fromEnv = String.fromEnvironment('API_BASE_URL');
  if (fromEnv.isNotEmpty) return fromEnv;
  if (Platform.isAndroid) return 'https://10.0.2.2:7000/api';
  return 'https://localhost:7000/api';
}
```

Two common traps:

- An Android emulator silently fails with "cannot reach server" when the URL is `localhost`, because that is the emulator itself.
- If the backend redirects `http` to `https` using the host name from its own configuration, the redirect can point back to `localhost` and fail on Android. Use `https` directly in the app.

A backend that only listens on `127.0.0.1` is reachable from the Android emulator through `10.0.2.2`, but not from a real phone. For a real phone, bind the server to `0.0.0.0` and use the LAN IP.

### Interceptors

Use interceptors for cross cutting concerns:

| Concern | Interceptor |
|---|---|
| Auth header or cookie | Request interceptor |
| Token refresh on 401 | Error interceptor |
| Error mapping | Error interceptor |
| Logging | Debug only |
| Retry | Optional, idempotent requests only |

Never enable request or response logging in release builds. Logs can leak tokens and personal data.

### Cookie auth vs token auth

Cookie auth:

- The backend sets `HttpOnly` cookies.
- Mobile apps need a cookie jar to persist and resend them.
- Use `cookie_jar` with `dio_cookie_manager`.
- Store the jar in secure storage, not a plain file.

Token auth:

- The backend returns access and refresh tokens.
- Store them with `flutter_secure_storage`.
- Send `Authorization: Bearer <token>`.
- Never store tokens in `shared_preferences`.

### Token refresh pattern

- On 401, try refresh once.
- Queue requests while refresh is running.
- If refresh fails, clear the session and return to login.
- Prevent refresh loops with a flag and a single in flight refresh.

### Error mapping

Convert `DioException` into a friendly `AppException` inside the API layer.

```dart
class AppException implements Exception {
  const AppException(this.message);
  final String message;
}
```

The UI should show `AppException.message`, never a raw stack trace.

### Other Dio features

- `CancelToken` for cancelled screens.
- `onSendProgress` for uploads.
- `onReceiveProgress` for downloads.
- `MultipartRequest` or `FormData` for documents.

---

## 9. Models and JSON

- Parse defensively. Use `as Type?` and defaults.
- Keep `fromJson` tolerant of missing fields.
- Match the backend naming policy. Snake case APIs need snake case keys.
- Keep models free of UI code.
- Use `freezed` and `json_serializable` only if the project benefits from code generation.
- Split API models from UI state when their shapes diverge.

Example:

```dart
factory UserModel.fromJson(Map<String, dynamic> json) {
  return UserModel(
    id: json['id']?.toString() ?? '',
    name: json['display_name'] as String?,
    permissions: (json['permissions'] as List<dynamic>? ?? const [])
        .map((e) => e.toString())
        .toList(),
  );
}
```

---

## 10. Authentication architecture

Separate authentication concerns:

| Concern | Where |
|---|---|
| Session state | `SessionViewModel` at app level |
| Screen form state | Screen level ViewModel |
| HTTP calls | `auth_api.dart` |
| Token or cookie storage | `core/storage` |

Typical flows:

1. Login
2. MFA or OTP verification
3. Forgot password
4. Reset password
5. Change password
6. Set password, first login or forced change
7. Logout

### Session restore

On app start:

1. Check for a stored session or refresh token.
2. Try refresh.
3. On success, load the user and permissions.
4. On failure, clear storage and show login.

Show a splash screen while this runs.

### Logout

Logout must clear:

- Tokens or cookies
- Session state
- Cached personal data
- Image cache if it contains private images
- Navigation stack, use `pushAndRemoveUntil`

Notify the backend as well.

### MFA

If the backend returns a "MFA required" flag:

1. Show the MFA field.
2. Resubmit login with the code.
3. Handle invalid or expired code as a normal validation error.

---

## 11. Authorization and permissions

Authentication answers "who are you". Authorization answers "what can you do".

Recommended model: permission strings returned by the backend.

```dart
abstract final class Permissions {
  static const invoiceView = 'invoice.view';
  static const invoiceEdit = 'invoice.edit';
  static const paymentApprove = 'payment.approve';
}
```

### Service

```dart
class PermissionService {
  PermissionService(this.session);
  final SessionViewModel session;

  bool can(String permission) =>
      session.permissions.contains(permission);
}
```

Register it with `ProxyProvider` so it updates when the session changes.

### Four check points

| Layer | Purpose |
|---|---|
| App start | Load permissions before showing features |
| Navigation | Block screens the user cannot open |
| Widgets | Hide or disable actions |
| API | Map 403 responses to an access denied state |

### Widget gate

```dart
class PermissionGate extends StatelessWidget {
  const PermissionGate({
    required this.permission,
    required this.child,
    this.fallback,
  });

  final String permission;
  final Widget child;
  final Widget? fallback;

  @override
  Widget build(BuildContext context) {
    final allowed = context.watch<PermissionService>().can(permission);
    return allowed ? child : (fallback ?? const SizedBox.shrink());
  }
}
```

### Rules

- Default deny.
- Hide or disable actions the user cannot perform.
- Filter bottom navigation items by permission.
- Never rely on the client for security. The backend must enforce every permission.
- Handle 403 explicitly.
- Refresh permissions after role changes or long sessions.
- Do not use `shared_preferences` as the source of truth for permissions.

### Role vs scope

Roles are coarse. Scopes are fine grained: own record, department, or all records. If the backend supports scopes, check them in the API and in the UI, and always enforce them on the server.

---

## 12. Localization and RTL

Use the official approach:

- `flutter_localizations`
- `intl`
- ARB files in `lib/l10n`
- Generated `AppLocalizations`

```yaml
flutter:
  generate: true
```

```dart
MaterialApp(
  locale: localeViewModel.locale,
  supportedLocales: const [Locale('en'), Locale('ur')],
  localizationsDelegates: AppLocalizations.localizationsDelegates,
)
```

### Strings

- Never hardcode user visible strings.
- Namespace keys by feature: `auth.login.title`.
- Keep English and Urdu ARB files in sync.

### RTL safe layout

Use directional APIs:

| Instead of | Use |
|---|---|
| `EdgeInsets.only(left: 8)` | `EdgeInsetsDirectional.only(start: 8)` |
| `Alignment.centerLeft` | `AlignmentDirectional.centerStart` |
| `TextAlign.left` | `TextAlign.start` |

Mirror icons only when direction matters. Do not mirror logos or numbers.

### Urdu fonts

- Bundle fonts in `assets/fonts` and declare them in `pubspec.yaml`.
- Do not depend on runtime font download for production apps.
- Use a readable font for body text, for example Noto Naskh Arabic.
- Use a calligraphic font for headings only, for example Noto Nastaliq Urdu.
- Nastaliq needs extra line height. Test for clipping on both platforms.
- Check the font license before shipping.

### Numbers and dates

- Do not force Arabic-Indic digits. Many Urdu users prefer Latin digits.
- Format dates and numbers with `intl` per locale.
- Keep machine readable values in Latin digits.

### Testing

- Add RTL golden tests.
- Test long Urdu strings for overflow.
- Test both locales on small screens.

---

## 13. Theming and shared UI

- Keep every design token in `core/theme/app_theme.dart` (`AppColors`).
- Build `AppTheme.light()` and `AppTheme.dark()` explicitly from those tokens; do not use `ColorScheme.fromSeed` for a brand palette that must match a spec.
- Map roles once: `primary` = brand blue, `surface` = page, `error`/`errorContainer` = danger, `tertiary` = success.
- Wire both themes in `MaterialApp` (`theme`, `darkTheme`, `themeMode`) so system dark mode works.
- Follow the system theme unless the product explicitly asks for a fixed mode.
- Keep spacing, radius, and text styles consistent.
- Shared widgets live in `core/widgets` and must be presentational only.
- Shared widgets must not call APIs or read app state.
- Use `Theme.of(context)` and `AppColors` instead of ad-hoc hex values inside features.
- Build responsive layouts with `LayoutBuilder` and `MediaQuery`.
- Avoid fixed widths and heights for text containers.
- Support text scaling. Test with large font sizes.

---

## 14. Platform notes: iOS and Android

| Area | Guidance |
|---|---|
| Layout | `SafeArea`, `LayoutBuilder`, `MediaQuery` |
| Keyboard | `resizeToAvoidBottomInset`, scroll views, `viewInsets` |
| Adaptive widgets | `.adaptive` constructors for switch, slider, progress |
| Back | Android hardware back via `PopScope`, iOS swipe back |
| Permissions | Declare in Android manifest and iOS `Info.plist` with clear text |
| Storage | Keychain on iOS, Keystore on Android |
| Networking | Android network security config, iOS ATS strict |
| Splash | Android 12 splash API and iOS launch screen |
| Fonts | Bundle and test on both platforms |
| Minimum OS | Agree with the team and document it |
| Testing | Test on real devices, not only simulators |

---

## 15. Security checklist for penetration testing

Client side security reduces risk but cannot replace server side enforcement.

### Secrets and build

- No API keys, passwords, or private keys in source.
- Configuration through build time variables or secure CI secrets.
- Obfuscate release builds and keep symbols private.
- Disable debug logs in release.
- Remove test accounts and test endpoints from production.

### Transport

- HTTPS only.
- Disable cleartext traffic on Android.
- Use strict App Transport Security on iOS.
- Consider certificate pinning with at least one backup pin.
- Never disable certificate validation in release.
- If a debug-only bypass for local self-signed certificates is needed, restrict
  it to `kDebugMode`, loopback, emulator hosts and private LAN ranges. Never
  ship it.
- Allow cleartext HTTP only in the debug manifest, never in the main manifest.
- Treat `--dart-define` and `.env` values as public. They are compiled into the
  binary.

### Storage

- Tokens in Keychain or Keystore.
- No personal data in plain shared preferences.
- Disable Android backups for sensitive data.
- Clear sensitive data on logout.
- Avoid caching private responses unless required and encrypted.

### Session

- Short lived access tokens.
- Refresh token rotation.
- Inactivity timeout.
- Logout clears server and client state.
- Re-authenticate for sensitive actions, optionally with biometrics.

### UI protection

- Block screenshots on sensitive screens using platform flags.
- Prevent tapjacking with obscured touch protection on Android.
- Mask sensitive values by default.
- Avoid showing full identifiers unless needed.

### Integrity and environment

- Consider Play Integrity on Android and App Attest on iOS.
- Root and jailbreak detection is optional and bypassable. Use it as a signal, not a hard guarantee.
- Detect and handle emulator usage according to policy.

### Deep links and WebViews

- Allowlist deep link hosts and paths.
- Validate and sanitize all parameters.
- Avoid WebViews for sensitive flows.
- If a WebView is required, restrict navigation and disable file access.

### Dependencies

- Review licenses.
- Track maintenance status.
- Run dependency and vulnerability checks in CI.
- Remove unused packages.

### Server side

- Every endpoint enforces authentication and authorization.
- Validate input on the server.
- Rate limit authentication and sensitive endpoints.
- Do not leak stack traces or internal details.

---

## 16. Error handling

- Convert low level errors into `AppException` at the API boundary.
- Show short, human readable messages.
- Keep technical details in logs, never in the UI.
- Distinguish network, validation, authentication, authorization, and server errors.
- Provide a retry action for network errors.
- Never swallow errors silently.

Suggested mapping:

| Condition | Message |
|---|---|
| No connection | Check your connection and try again |
| Timeout | Server took too long, try again |
| 400 validation | Show backend message |
| 401 | Session expired, please login |
| 403 | You do not have access |
| 500 | Server error, try later |

---

## 17. Testing strategy

| Type | Scope | Examples |
|---|---|---|
| Unit | ViewModels, mappers, services | Login state, permission checks |
| Widget | Screens and shared widgets | Form validation, error banner |
| Golden | Visual regressions | English and Urdu RTL |
| Integration | Real flows | Login, refresh, logout |

Rules:

- ViewModels must be testable without widgets.
- Mock the API, not Dio internals, when possible.
- Test permission denied paths.
- Test session expiry.
- Test both locales.
- Keep one integration test that reaches the real local backend. It catches
  wrong hosts, TLS trust and redirect problems that mocks never see.

---

## 18. CI/CD and release

Minimum pipeline:

1. Format check.
2. Static analysis.
3. Unit and widget tests.
4. Build for Android and iOS.
5. Security checks for dependencies.
6. Publish artifacts.

Release build example:

```bash
flutter build apk --release \
  --obfuscate \
  --split-debug-info=build/symbols
```

- Keep symbol files private.
- Use proper signing keys, never debug keys.
- Version code and name from CI.
- Store release secrets in the CI secret manager.

---

## 19. Dependency policy

- Add a package only when it saves meaningful work.
- Prefer actively maintained packages.
- Check the last publish date and open issues.
- Check the license.
- Pin versions in `pubspec.yaml` for long lived projects.
- Run `flutter pub outdated` regularly.
- Remove packages that are no longer used.
- Avoid overlapping packages that do the same job.

Suggested baseline:

| Need | Package |
|---|---|
| State | `provider` |
| HTTP | `dio` |
| Cookies | `cookie_jar`, `dio_cookie_manager` |
| Secure storage | `flutter_secure_storage` |
| Icons | One icon pack only |
| Animation | `flutter_animate` |
| Loading placeholders | `skeletonizer` or `shimmer` |
| Images | `cached_network_image` |
| Vector assets | `flutter_svg` |
| Spacing | `gap` |
| OTP input | `pinput` |

---

## 20. Anti-patterns

Avoid:

- Business logic inside widgets.
- API calls inside screens.
- `BuildContext` inside ViewModels.
- One giant ViewModel for the whole app.
- Creating providers inside `build`.
- Hardcoded user visible strings.
- Hardcoded colors and sizes everywhere.
- `left` and `right` in layouts.
- Raw `Dio` calls in features.
- Tokens in `shared_preferences`.
- Logging tokens or personal data.
- Disabling certificate validation in release.
- Using `localhost` for an Android emulator or a real phone.
- Putting secrets in `--dart-define` or an `.env` asset.
- Trusting client side permission checks.
- Copy pasting the same widget instead of extracting it.
- Adding packages without checking maintenance and license.

---

## 21. New feature checklist

1. Create the feature folder.
2. Add the model.
3. Add the API class.
4. Add the ViewModel with loading, error, and data state.
5. Build the screen.
6. Move reusable widgets to `core/widgets`.
7. Add permission checks for navigation and actions.
8. Add localization keys.
9. Handle loading, empty, error, and success states.
10. Add unit and widget tests.
11. Run analysis and tests.
12. Test on Android and iOS.

---

## 22. Decision log

| Decision | Reason |
|---|---|
| Feature-first MVVM | Balanced structure for large apps, easy for beginners |
| Provider with `ChangeNotifier` | Simple, widely used, low boilerplate |
| Navigator 1.0 with direct pushes | Explicit, easy to read, no route table to maintain |
| Dio | Interceptors, timeouts, cancellation, upload progress |
| One shared `ApiClient` | Central configuration and security |
| Platform-aware API base URL | Android emulator and iOS simulator work without editing a URL |
| `.env` files with `--dart-define-from-file` | One file holds all config and is easy to change |
| Debug-only local TLS bypass | Local certificates are self-signed; release stays strict |
| Cleartext only in the debug manifest | Local convenience without weakening release |
| Shared IDE run configurations | Every developer runs the same env file and flags |
| A connectivity integration test | Catches host, TLS and redirect mistakes that unit tests cannot |
| Cookie jar for cookie auth | Backend uses HttpOnly cookies |
| Secure storage for tokens and cookies | Keychain and Keystore protection |
| Permission strings, default deny | Clear, testable authorization |
| Server side authorization required | Client checks are not security |
| ARB based localization | Official Flutter approach |
| Bundled fonts | Consistent rendering, no runtime download |
| Minimal dependency set | Lower maintenance and security risk |
| Screen scoped ViewModels | Automatic disposal, isolated state |
| No `domain` layer initially | Avoid boilerplate until rules justify it |
| Explicit `AppColors` tokens, no seed color | Palette must match the approved design exactly |
| Light and dark themes from day one | System dark mode works and new screens stay consistent |

When a decision changes, add a new row with the reason. Do not rewrite history silently.

---

## 23. Beginner learning path

| Step | Goal |
|---|---|
| 1 | Folder structure and one static screen |
| 2 | Navigator `push`, `pop`, `pushReplacement` |
| 3 | Provider counter or fake login, no API |
| 4 | One real GET request with Dio |
| 5 | Full login flow with a ViewModel |
| 6 | Error, loading, and empty states |
| 7 | Permissions and guards |
| 8 | Localization and RTL |
| 9 | Tests |
| 10 | Release build hardening |

Learn one layer at a time. Do not mix state management and networking on the first day.

---

## Appendix A: Minimal project tree

```
lib/
  main.dart
  core/
    api_client.dart
    errors/
    navigation/
    security/
    storage/
    theme/
    widgets/
  features/
    auth/
      auth_api.dart
      models/
      screens/
      viewmodels/
      widgets/
    home/
      home_screen.dart
      home_viewmodel.dart
      home_api.dart
      home_model.dart
  l10n/
    app_en.arb
    app_ur.arb
```

## Appendix B: Session ViewModel

```dart
class SessionViewModel extends ChangeNotifier {
  UserModel? _user;

  UserModel? get user => _user;

  List<String> get permissions => _user?.permissions ?? const [];

  bool get isLoggedIn => _user != null;

  bool can(String permission) => permissions.contains(permission);

  void setUser(UserModel value) {
    _user = value;
    notifyListeners();
  }

  void clear() {
    _user = null;
    notifyListeners();
  }
}
```

## Appendix C: App bootstrap

```dart
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  ApiClient.instance.init();

  runApp(
    MultiProvider(
      providers: [
        Provider<AuthApi>(create: (_) => AuthApi(ApiClient.instance.client)),
        ChangeNotifierProvider(create: (_) => SessionViewModel()),
        ProxyProvider<SessionViewModel, PermissionService>(
          update: (_, session, __) => PermissionService(session),
        ),
      ],
      child: const App(),
    ),
  );
}
```

---

End of guide.
