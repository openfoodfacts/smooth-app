import 'package:flutter_test/flutter_test.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/helpers/taxonomy_helper.dart';

void main() {
  group('filterAdditives', () {
    final Map<String, TaxonomyAdditive> additives = <String, TaxonomyAdditive>{
      'en:e330': TaxonomyAdditive.fromJson(<String, dynamic>{
        'name': <String, String>{'en': 'Citric acid'},
        'e_number': <String, String>{'en': 'E330'},
      }),
      'en:e300': TaxonomyAdditive.fromJson(<String, dynamic>{
        'name': <String, String>{'en': 'Ascorbic acid'},
        'e_number': <String, String>{'en': 'E300'},
      }),
      'en:e100': TaxonomyAdditive.fromJson(<String, dynamic>{
        'name': <String, String>{'en': 'Curcumin'},
      }),
      'en:e999': TaxonomyAdditive.fromJson(<String, dynamic>{
        'e_number': <String, String>{'en': 'E999'},
      }),
    };

    test('returns all additives when query is empty or whitespace', () {
      final Map<String, TaxonomyAdditive> emptyResult = filterAdditives(
        additives,
        '',
      );
      final Map<String, TaxonomyAdditive> spaceResult = filterAdditives(
        additives,
        '   ',
      );

      expect(emptyResult.keys, unorderedEquals(additives.keys));
      expect(spaceResult.keys, unorderedEquals(additives.keys));
    });

    test('matches additive name case-insensitively', () {
      final Map<String, TaxonomyAdditive> result = filterAdditives(
        additives,
        'CITRIC',
      );

      expect(result.keys, equals(<String>['en:e330']));
    });

    test('matches partial name across multiple additives', () {
      final Map<String, TaxonomyAdditive> result = filterAdditives(
        additives,
        'acid',
      );

      expect(result.keys, unorderedEquals(<String>['en:e330', 'en:e300']));
    });

    test('matches eNumber case-insensitively', () {
      final Map<String, TaxonomyAdditive> result = filterAdditives(
        additives,
        'e300',
      );

      expect(result.keys, equals(<String>['en:e300']));
    });

    test('handles entries with missing name or eNumber safely', () {
      final Map<String, TaxonomyAdditive> byNameOnly = filterAdditives(
        additives,
        'curcumin',
      );
      final Map<String, TaxonomyAdditive> byENumberOnly = filterAdditives(
        additives,
        'E999',
      );

      expect(byNameOnly.keys, equals(<String>['en:e100']));
      expect(byENumberOnly.keys, equals(<String>['en:e999']));
    });

    test('returns empty map when no additive matches', () {
      final Map<String, TaxonomyAdditive> result = filterAdditives(
        additives,
        'not-an-additive',
      );

      expect(result, isEmpty);
    });
  });
}
