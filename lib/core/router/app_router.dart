import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:talker_flutter/talker_flutter.dart';

import '../../features/packages/presentation/package_detail_screen.dart';
import '../../features/packages/presentation/package_providers.dart';
import '../../features/packages/presentation/packages_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final talker = ref.watch(talkerProvider);

  return GoRouter(
    initialLocation: '/',
    observers: [TalkerRouteObserver(talker)],
    routes: [
      GoRoute(path: '/', builder: (context, state) => const PackagesScreen()),
      GoRoute(
        path: '/package/:id',
        builder: (context, state) {
          final packageId = state.pathParameters['id'] ?? '';
          return PackageDetailScreen(packageId: packageId);
        },
      ),
      GoRoute(
        path: '/logs',
        builder: (context, state) => TalkerScreen(talker: talker),
      ),
    ],
  );
});
