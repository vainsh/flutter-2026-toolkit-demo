import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../domain/flutter_package.dart';
import 'package_providers.dart';

class PackagesScreen extends ConsumerWidget {
  const PackagesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCategory = ref.watch(selectedCategoryProvider);
    final packagesAsync = ref.watch(filteredPackagesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter 2026 Toolkit'),
        actions: [
          IconButton(
            tooltip: 'Open Talker Logs',
            onPressed: () => context.push('/logs'),
            icon: const Icon(Icons.terminal),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 52,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              scrollDirection: Axis.horizontal,
              itemCount: PackageCategory.values.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = PackageCategory.values[index];
                final isSelected = category == selectedCategory;

                return FilterChip(
                  label: Text(category.label),
                  selected: isSelected,
                  onSelected: (_) {
                    ref
                        .read(selectedCategoryProvider.notifier)
                        .select(category);
                  },
                );
              },
            ),
          ),
          Expanded(
            child: packagesAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Failed to load catalog: $error'),
                      const SizedBox(height: 12),
                      FilledButton(
                        onPressed: () =>
                            ref.read(packageCatalogProvider.notifier).refresh(),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              ),
              data: (packages) => RefreshIndicator(
                onRefresh: () =>
                    ref.read(packageCatalogProvider.notifier).refresh(),
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: packages.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final pkg = packages[index];
                    return Card(
                      child: ListTile(
                        title: Text(
                          '${pkg.name}  (${pkg.pubVersion})',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(pkg.tagline),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => context.push('/package/${pkg.id}'),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
