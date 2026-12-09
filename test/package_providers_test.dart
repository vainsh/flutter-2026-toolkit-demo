import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:flutter_2026_toolkit_demo/features/packages/data/package_repository.dart';
import 'package:flutter_2026_toolkit_demo/features/packages/domain/flutter_package.dart';
import 'package:flutter_2026_toolkit_demo/features/packages/presentation/package_providers.dart';

class MockPackageRepository extends Mock implements PackageRepository {}

void main() {
  test('filters catalog packages by selected category', () async {
    final mockRepository = MockPackageRepository();
    when(() => mockRepository.fetchPackages()).thenAnswer(
      (_) async => const [
        FlutterPackage(
          id: 'riverpod',
          name: 'flutter_riverpod',
          category: PackageCategory.state,
          tagline: 'State management',
          whyUseIt: 'Composable providers',
          pubVersion: '^3.4.1',
        ),
        FlutterPackage(
          id: 'dio',
          name: 'dio',
          category: PackageCategory.networking,
          tagline: 'HTTP client',
          whyUseIt: 'Interceptors and cancellation',
          pubVersion: '^5.11.1',
        ),
      ],
    );

    final container = ProviderContainer(
      overrides: [packageRepositoryProvider.overrideWithValue(mockRepository)],
    );
    addTearDown(container.dispose);

    await container.read(packageCatalogProvider.future);

    expect(container.read(filteredPackagesProvider).value, hasLength(2));

    container
        .read(selectedCategoryProvider.notifier)
        .select(PackageCategory.networking);

    final filtered = container.read(filteredPackagesProvider).value;
    expect(filtered, hasLength(1));
    expect(filtered!.first.id, 'dio');
  });
}
