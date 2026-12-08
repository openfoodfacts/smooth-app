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

    test('returns false for unrelated text', () async {
      final ContinuousScanModel model = ContinuousScanModel();
      expect(await model.onScan('random text here'), isFalse);
    });
  });
}
