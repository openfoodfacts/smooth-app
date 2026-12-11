import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smooth_app/cards/category_cards/asset_cache_helper.dart';
import 'package:smooth_app/cards/category_cards/svg_safe_network.dart';

const String _sampleSvg =
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 10 10"><rect width="10" height="10" fill="green"/></svg>';

class _FakeAssetBundle extends CachingAssetBundle {
  _FakeAssetBundle(this.assets);

  final Map<String, String> assets;

  @override
  Future<ByteData> load(String key) async {
    final String? content = assets[key];
    if (content == null) {
      throw FlutterError('Asset not found: $key');
    }
    final Uint8List bytes = Uint8List.fromList(utf8.encode(content));
    return ByteData.view(bytes.buffer);
  }
}

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('svg_safe_network_test_');
    SvgSafeNetwork.clearMemoryCacheForTesting();
    SvgSafeNetwork.cacheDirectoryOverride = () async => tempDir;
    SvgSafeNetwork.httpClientOverride = null;
    SvgSafeNetwork.assetBundleOverride = null;
  });

  tearDown(() async {
    SvgSafeNetwork.clearMemoryCacheForTesting();
    SvgSafeNetwork.cacheDirectoryOverride = null;
    SvgSafeNetwork.httpClientOverride = null;
    SvgSafeNetwork.assetBundleOverride = null;
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  testWidgets('reads bundled asset first without making network calls', (
    WidgetTester tester,
  ) async {
    int networkCalls = 0;
    SvgSafeNetwork.assetBundleOverride = _FakeAssetBundle(<String, String>{
      'assets/cache/nova-group-1.svg': _sampleSvg,
    });
    SvgSafeNetwork.httpClientOverride = MockClient((
      http.Request request,
    ) async {
      networkCalls++;
      return http.Response(_sampleSvg, 200);
    });

    const AssetCacheHelper helper = AssetCacheHelper(
      <String>['assets/cache/nova-group-1.svg'],
      'https://static.openfoodfacts.org/images/attributes/dist/nova-group-1.svg',
      width: 24,
      height: 24,
      semanticsLabel: 'NOVA 1',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: SvgSafeNetwork(helper, key: helper.getKey()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(SvgPicture), findsOneWidget);
    expect(networkCalls, 0);
  });

  testWidgets(
    'persists downloaded SVG to disk cache and serves it across cold starts without network',
    (WidgetTester tester) async {
      int networkCalls = 0;
      SvgSafeNetwork.assetBundleOverride = _FakeAssetBundle(<String, String>{});
      SvgSafeNetwork.httpClientOverride = MockClient((
        http.Request request,
      ) async {
        networkCalls++;
        return http.Response(_sampleSvg, 200);
      });

      const AssetCacheHelper helper = AssetCacheHelper(
        <String>['assets/cache/non-existent-icon.svg'],
        'https://static.openfoodfacts.org/images/attributes/dist/non-existent-icon.svg',
        width: 24,
        height: 24,
        semanticsLabel: 'Test Icon',
      );

      // First load: fetches from network and writes to disk cache.
      await tester.pumpWidget(
        const MaterialApp(
          home: SvgSafeNetwork(helper, key: ValueKey<String>('first')),
        ),
      );
      await tester.pump();
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pumpAndSettle();
      expect(networkCalls, 1);
      expect(find.byType(SvgPicture), findsOneWidget);

      // Simulate cold start: clear in-memory cache and make network fail.
      SvgSafeNetwork.clearMemoryCacheForTesting();
      SvgSafeNetwork.httpClientOverride = MockClient((
        http.Request request,
      ) async {
        networkCalls++;
        throw const SocketException('Failed host lookup');
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: SvgSafeNetwork(helper, key: ValueKey<String>('second')),
        ),
      );
      await tester.pump();
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pumpAndSettle();

      // Served from disk cache without hitting the network again.
      expect(networkCalls, 1);
      expect(find.byType(SvgPicture), findsOneWidget);
    },
  );
}
