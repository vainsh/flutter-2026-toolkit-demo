import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:talker_flutter/talker_flutter.dart';

import 'package:flutter_2026_toolkit_demo/features/packages/data/package_repository.dart';
import 'package:flutter_2026_toolkit_demo/features/packages/domain/flutter_package.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio mockDio;
  late Talker talker;

  setUp(() {
    mockDio = MockDio();
    talker = Talker(settings: TalkerSettings(useConsoleLogs: false));
  });

  test('maps remote JSON array into FlutterPackage list', () async {
    when(() => mockDio.get<List<dynamic>>('/flutter-tools-2026')).thenAnswer(
      (_) async => Response<List<dynamic>>(
        requestOptions: RequestOptions(path: '/flutter-tools-2026'),
        statusCode: 200,
        data: [
          {
            'id': 'riverpod',
            'name': 'flutter_riverpod',
            'category': 'state',
            'tagline': 'Compile-safe state management.',
            'whyUseIt': 'Clean async orchestration and test overrides.',
            'pubVersion': '^3.4.1',
          },
        ],
      ),
    );

    final repository = DioPackageRepository(
      dio: mockDio,
      talker: talker,
      useLocalCatalog: false,
    );

    final result = await repository.fetchPackages();

    expect(result, hasLength(1));
    expect(result.first.name, 'flutter_riverpod');
    expect(result.first.category, PackageCategory.state);
  });

  test('rethrows DioException on network failure', () async {
    final requestOptions = RequestOptions(path: '/flutter-tools-2026');
    when(() => mockDio.get<List<dynamic>>('/flutter-tools-2026')).thenThrow(
      DioException(
        requestOptions: requestOptions,
        type: DioExceptionType.connectionTimeout,
      ),
    );

    final repository = DioPackageRepository(
      dio: mockDio,
      talker: talker,
      useLocalCatalog: false,
    );

    await expectLater(repository.fetchPackages(), throwsA(isA<DioException>()));
  });
}
