# Flutter 2026 Toolkit Demo

Companion demo repository for **[Top Flutter Tools & Libraries in 2026](https://vainshlabs.com/blog/top-20-flutter-lib)** on VainshLabs.

This small, runnable application puts several core pieces of the 2026 Flutter production stack together in one place without unnecessary boilerplate:

- **Riverpod (`flutter_riverpod`):** Dependency injection, `AsyncNotifier`, `Notifier`, and `ProviderContainer` overrides in tests
- **GoRouter (`go_router`):** Declarative routes (`/`, `/package/:id`, `/logs`) with route observation
- **Dio (`dio`):** Configured client with timeouts and `AuthTokenInterceptor`
- **Secure Storage (`flutter_secure_storage`):** Abstracted behind `TokenStorage` so tests stay platform-independent
- **Talker (`talker_flutter`, `talker_dio_logger`):** In-app HTTP, navigation, and error log viewer
- **Mocktail (`mocktail`):** Zero-codegen unit tests for repositories and Riverpod providers

## Project Structure

```text
lib/
├── core/
│   ├── logging/app_talker.dart          # Talker configuration
│   ├── network/dio_client.dart          # Dio setup + AuthTokenInterceptor + TalkerDioLogger
│   ├── router/app_router.dart           # GoRouter routes + TalkerRouteObserver
│   └── storage/token_storage.dart       # TokenStorage abstraction + FlutterSecureStorage
├── features/
│   └── packages/
│       ├── data/package_repository.dart # DioPackageRepository + offline demo catalog
│       ├── domain/flutter_package.dart  # Immutable Dart 3 model + PackageCategory enum
│       └── presentation/
│           ├── package_providers.dart   # Riverpod providers & AsyncNotifier
│           ├── packages_screen.dart     # Category chips + refreshable catalog UI
│           └── package_detail_screen.dart
└── main.dart
```

## Running Locally

```bash
flutter pub get
flutter test
flutter run
```

Tap the terminal icon in the top app bar to inspect live Talker HTTP and navigation logs directly inside the app.

## Related Reading

- Full 2026 Guide: [Top Flutter Tools & Libraries in 2026](https://vainshlabs.com/blog/top-20-flutter-lib)
- Clean Widget Architecture Demo: [vainsh/flutter-srp-clean-widgets](https://github.com/vainsh/flutter-srp-clean-widgets)
