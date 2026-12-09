import 'package:dio/dio.dart';
import 'package:talker_flutter/talker_flutter.dart';

import '../domain/flutter_package.dart';

abstract interface class PackageRepository {
  Future<List<FlutterPackage>> fetchPackages();
}

/// Fetches packages via Dio with clean error mapping and a local seed fallback
/// so the demo application remains usable offline or without a live API.
class DioPackageRepository implements PackageRepository {
  DioPackageRepository({
    required Dio dio,
    required Talker talker,
    bool useLocalCatalog = true,
  }) : _dio = dio,
       _talker = talker,
       _useLocalCatalog = useLocalCatalog;

  final Dio _dio;
  final Talker _talker;
  final bool _useLocalCatalog;

  @override
  Future<List<FlutterPackage>> fetchPackages() async {
    if (_useLocalCatalog) {
      await Future<void>.delayed(const Duration(milliseconds: 250));
      _talker.info('Loaded curated 2026 Flutter toolkit catalog.');
      return _curated2026Catalog;
    }

    try {
      final response = await _dio.get<List<dynamic>>('/flutter-tools-2026');
      final items = response.data ?? const <dynamic>[];
      return items
          .whereType<Map<String, dynamic>>()
          .map(FlutterPackage.fromJson)
          .toList(growable: false);
    } on DioException catch (error, stackTrace) {
      _talker.handle(
        error,
        stackTrace,
        'Failed to fetch remote package catalog',
      );
      rethrow;
    }
  }
}

const List<FlutterPackage> _curated2026Catalog = [
  FlutterPackage(
    id: 'riverpod',
    name: 'flutter_riverpod',
    category: PackageCategory.state,
    tagline: 'Compile-safe dependency injection & async state orchestration.',
    whyUseIt:
        'Eliminates BuildContext coupling, supports clean ProviderContainer unit tests, and handles async caching cleanly.',
    pubVersion: '^3.4.1',
  ),
  FlutterPackage(
    id: 'bloc',
    name: 'flutter_bloc',
    category: PackageCategory.state,
    tagline: 'Predictable event-to-state transitions for large teams.',
    whyUseIt:
        'Explicit state machines, strict mounted/async safeguards, and battle-tested bloc_test ergonomics.',
    pubVersion: '^9.1.2',
  ),
  FlutterPackage(
    id: 'signals',
    name: 'signals_flutter',
    category: PackageCategory.state,
    tagline: 'Fine-grained reactive primitives with minimal boilerplate.',
    whyUseIt:
        'Surgical rebuilds for high-frequency UI updates such as editors, dashboards, and live telemetry.',
    pubVersion: '^5.x',
  ),
  FlutterPackage(
    id: 'dio',
    name: 'dio',
    category: PackageCategory.networking,
    tagline: 'Production HTTP client with interceptors and cancellation.',
    whyUseIt:
        'Centralizes auth token injection, retries, timeouts, and structured logging in one place.',
    pubVersion: '^5.11.1',
  ),
  FlutterPackage(
    id: 'talker',
    name: 'talker_flutter',
    category: PackageCategory.networking,
    tagline: 'In-app log inspector for HTTP, state transitions, and errors.',
    whyUseIt:
        'Gives QA and developers an instant on-device console without plugging into a laptop.',
    pubVersion: '^5.0.0',
  ),
  FlutterPackage(
    id: 'go_router',
    name: 'go_router',
    category: PackageCategory.routing,
    tagline: 'Declarative URL-driven routing and deep-link navigation.',
    whyUseIt:
        'Handles nested ShellRoutes, auth redirects, and mobile/web URL parity cleanly.',
    pubVersion: '^18.1.0',
  ),
  FlutterPackage(
    id: 'secure_storage',
    name: 'flutter_secure_storage',
    category: PackageCategory.storage,
    tagline: 'Hardware-backed Keychain & Keystore persistence.',
    whyUseIt:
        'Keeps JWTs, refresh tokens, and local encryption keys out of plaintext preferences.',
    pubVersion: '^9.2.4',
  ),
  FlutterPackage(
    id: 'drift',
    name: 'drift',
    category: PackageCategory.storage,
    tagline: 'Type-safe reactive SQLite across mobile, desktop, and Wasm web.',
    whyUseIt:
        'Essential when apps need offline-first streams, complex joins, and deterministic migrations.',
    pubVersion: '^2.26.x',
  ),
  FlutterPackage(
    id: 'mocktail',
    name: 'mocktail',
    category: PackageCategory.testing,
    tagline: 'Zero-codegen mocking library for Dart and Flutter tests.',
    whyUseIt:
        'Keeps unit and widget tests concise without build_runner overhead.',
    pubVersion: '^1.0.4',
  ),
  FlutterPackage(
    id: 'patrol',
    name: 'patrol',
    category: PackageCategory.testing,
    tagline: 'End-to-end UI testing with real native OS permission dialogs.',
    whyUseIt:
        'Drives camera, notification, and WebView prompts that standard integration_test cannot touch.',
    pubVersion: '^4.x',
  ),
];
