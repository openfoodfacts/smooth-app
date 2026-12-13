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

    test('returns false for numeric code shorter than 4 digits', () async {
      final ContinuousScanModel model = ContinuousScanModel();
      expect(await model.onScan('123'), isFalse);
    });
  });

  group('ContinuousScanModel.isValidScannedCode', () {
    test(
      'returns true for 5-digit numeric code',
      () => expect(ContinuousScanModel.isValidScannedCode('12345'), isTrue),
    );

    test(
      'returns true for 4-digit numeric code',
      () => expect(ContinuousScanModel.isValidScannedCode('1234'), isTrue),
    );

    test(
      'returns true for 8-digit numeric barcode',
      () => expect(ContinuousScanModel.isValidScannedCode('12345678'), isTrue),
    );

    test(
      'returns true for separator-less GS1 element string',
      () => expect(
        ContinuousScanModel.isValidScannedCode('010404478231711210ABC123'),
        isTrue,
      ),
    );

    test(
      'returns false for 3-digit numeric code',
      () => expect(ContinuousScanModel.isValidScannedCode('123'), isFalse),
    );

    test(
      'returns false for 2-digit numeric code',
      () => expect(ContinuousScanModel.isValidScannedCode('12'), isFalse),
    );

    test(
      'returns false for 1-digit numeric code',
      () => expect(ContinuousScanModel.isValidScannedCode('1'), isFalse),
    );

    test(
      'returns false for alphanumeric code',
      () => expect(ContinuousScanModel.isValidScannedCode('1234a'), isFalse),
    );

    test(
      'returns false for non-numeric text',
      () => expect(ContinuousScanModel.isValidScannedCode('abcd'), isFalse),
    );

    test(
      'returns false for https://openfoodfacts.app/',
      () => expect(
        ContinuousScanModel.isValidScannedCode('https://openfoodfacts.app/'),
        isFalse,
      ),
    );

    test(
      'returns false for URL without GS1 Application Identifiers',
      () => expect(
        ContinuousScanModel.isValidScannedCode(
          'https://example.com/some/page',
        ),
        isFalse,
      ),
    );
  });
}
