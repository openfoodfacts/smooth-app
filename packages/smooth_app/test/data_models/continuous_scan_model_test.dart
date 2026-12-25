import 'package:flutter_test/flutter_test.dart';
import 'package:smooth_app/data_models/continuous_scan_model.dart';

void main() {
  group('ContinuousScanModel.onScan', () {
    test('returns false for https://openfoodfacts.app/', () async {
      final ContinuousScanModel model = ContinuousScanModel();
      expect(await model.onScan('https://openfoodfacts.app/'), isFalse);
    });

    test(
      'returns false for a URL without GS1 Application Identifiers',
      () async {
        final ContinuousScanModel model = ContinuousScanModel();
        expect(await model.onScan('https://example.com/some/page'), isFalse);
      },
    );

    test('returns false for a URL with a numeric path segment', () async {
      final ContinuousScanModel model = ContinuousScanModel();
      expect(
        await model.onScan('https://example.com/news/2026/launch'),
        isFalse,
      );
    });

    test('returns false for numeric code shorter than 4 digits', () async {
      final ContinuousScanModel model = ContinuousScanModel();
      expect(await model.onScan('123'), isFalse);
    });
  });
}
