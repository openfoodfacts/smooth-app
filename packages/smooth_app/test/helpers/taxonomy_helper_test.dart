import 'package:flutter_test/flutter_test.dart';
import 'package:smooth_app/helpers/taxonomy_helper.dart';

void main() {
  group('filterTaxonomy', () {
    const Map<String, String> labels = <String, String>{
      'en:e330': 'E330 - Citric acid',
      'en:e300': 'E300 - Ascorbic acid',
      'en:e100': 'Curcumin',
    };

    test(
      'returns a copy with all entries when query is empty or whitespace',
      () {
        final Map<String, String> emptyResult = filterTaxonomy(labels, '');
        final Map<String, String> spaceResult = filterTaxonomy(labels, '   ');

        expect(emptyResult, equals(labels));
        expect(spaceResult, equals(labels));
        expect(identical(emptyResult, labels), isFalse);
      },
    );

    test('matches labels case-insensitively', () {
      final Map<String, String> result = filterTaxonomy(labels, 'CITRIC');

      expect(result, equals(<String, String>{'en:e330': 'E330 - Citric acid'}));
    });

    test('matches partial text across multiple entries', () {
      final Map<String, String> result = filterTaxonomy(labels, 'acid');

      expect(result.keys, unorderedEquals(<String>['en:e330', 'en:e300']));
    });

    test('matches E-number case-insensitively', () {
      final Map<String, String> result = filterTaxonomy(labels, 'e300');

      expect(
        result,
        equals(<String, String>{'en:e300': 'E300 - Ascorbic acid'}),
      );
    });

    test('returns empty map when nothing matches', () {
      expect(filterTaxonomy(labels, 'not-a-match'), isEmpty);
    });

    test('matches tag without language prefix when label has no code', () {
      expect(
        filterTaxonomy(labels, 'e100'),
        equals(<String, String>{'en:e100': 'Curcumin'}),
      );
      expect(filterTaxonomy(labels, 'e999'), isEmpty);
    });
  });
}
