import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:talker_flutter/talker_flutter.dart';

import '../../../core/logging/app_talker.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/storage/token_storage.dart';
import '../data/package_repository.dart';
import '../domain/flutter_package.dart';

final talkerProvider = Provider<Talker>((ref) => createAppTalker());

final tokenStorageProvider = Provider<TokenStorage>(
  (ref) => SecureTokenStorage(),
);

final dioProvider = Provider<Dio>((ref) {
  return createDioClient(
    tokenStorage: ref.watch(tokenStorageProvider),
    talker: ref.watch(talkerProvider),
  );
});

final packageRepositoryProvider = Provider<PackageRepository>((ref) {
  return DioPackageRepository(
    dio: ref.watch(dioProvider),
    talker: ref.watch(talkerProvider),
  );
});

class SelectedCategoryNotifier extends Notifier<PackageCategory> {
  @override
  PackageCategory build() => PackageCategory.all;

  void select(PackageCategory category) => state = category;
}

final selectedCategoryProvider =
    NotifierProvider<SelectedCategoryNotifier, PackageCategory>(
      SelectedCategoryNotifier.new,
    );

class PackageCatalogNotifier extends AsyncNotifier<List<FlutterPackage>> {
  @override
  Future<List<FlutterPackage>> build() {
    return ref.watch(packageRepositoryProvider).fetchPackages();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(packageRepositoryProvider).fetchPackages(),
    );
  }
}

final packageCatalogProvider =
    AsyncNotifierProvider<PackageCatalogNotifier, List<FlutterPackage>>(
      PackageCatalogNotifier.new,
    );

final filteredPackagesProvider = Provider<AsyncValue<List<FlutterPackage>>>((
  ref,
) {
  final selectedCategory = ref.watch(selectedCategoryProvider);
  final catalogAsync = ref.watch(packageCatalogProvider);

  return catalogAsync.whenData((packages) {
    if (selectedCategory == PackageCategory.all) return packages;
    return packages
        .where((pkg) => pkg.category == selectedCategory)
        .toList(growable: false);
  });
});
