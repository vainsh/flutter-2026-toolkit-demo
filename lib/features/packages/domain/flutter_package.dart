enum PackageCategory {
  all('All'),
  state('State Management'),
  networking('Networking'),
  routing('Routing'),
  storage('Storage & Security'),
  testing('Testing & DevOps');

  const PackageCategory(this.label);
  final String label;
}

class FlutterPackage {
  const FlutterPackage({
    required this.id,
    required this.name,
    required this.category,
    required this.tagline,
    required this.whyUseIt,
    required this.pubVersion,
  });

  final String id;
  final String name;
  final PackageCategory category;
  final String tagline;
  final String whyUseIt;
  final String pubVersion;

  factory FlutterPackage.fromJson(Map<String, dynamic> json) {
    final categoryName = json['category'] as String? ?? 'state';
    final category = PackageCategory.values.firstWhere(
      (item) => item.name == categoryName,
      orElse: () => PackageCategory.state,
    );

    return FlutterPackage(
      id: json['id'] as String,
      name: json['name'] as String,
      category: category,
      tagline: json['tagline'] as String,
      whyUseIt: json['whyUseIt'] as String,
      pubVersion: json['pubVersion'] as String,
    );
  }
}
