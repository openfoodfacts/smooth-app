// AppLocalizations getters must match generated arb key names (snake_case).
// ignore_for_file: non_constant_identifier_names

import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/product/product_type_extensions.dart';
import 'package:smooth_app/pages/product/simple_input/simple_input_page_helpers.dart';

class _FakeAppLocalizations extends Mock implements AppLocalizations {
  @override
  String get add_basic_details_product_name_hint => 'hint_food';
  @override
  String get add_basic_details_product_name_hint_beauty => 'hint_beauty';
  @override
  String get add_basic_details_product_name_hint_pet_food => 'hint_pet_food';
  @override
  String get add_basic_details_product_name_hint_product => 'hint_product';

  @override
  String get add_basic_details_product_name_help_good_examples_1 =>
      'name_good_1_food';
  @override
  String get add_basic_details_product_name_help_good_examples_1_beauty =>
      'name_good_1_beauty';
  @override
  String get add_basic_details_product_name_help_good_examples_1_pet_food =>
      'name_good_1_pet_food';
  @override
  String get add_basic_details_product_name_help_good_examples_1_product =>
      'name_good_1_product';

  @override
  String get add_basic_details_product_name_help_good_examples_2 =>
      'name_good_2_food';
  @override
  String get add_basic_details_product_name_help_good_examples_2_beauty =>
      'name_good_2_beauty';
  @override
  String get add_basic_details_product_name_help_good_examples_2_pet_food =>
      'name_good_2_pet_food';
  @override
  String get add_basic_details_product_name_help_good_examples_2_product =>
      'name_good_2_product';

  @override
  String get add_basic_details_product_name_help_bad_examples_1_example =>
      'name_bad_1_food';
  @override
  String
  get add_basic_details_product_name_help_bad_examples_1_example_beauty =>
      'name_bad_1_beauty';
  @override
  String
  get add_basic_details_product_name_help_bad_examples_1_example_pet_food =>
      'name_bad_1_pet_food';
  @override
  String
  get add_basic_details_product_name_help_bad_examples_1_example_product =>
      'name_bad_1_product';

  @override
  String get add_basic_details_product_name_help_bad_examples_2_example =>
      'name_bad_2_food';
  @override
  String
  get add_basic_details_product_name_help_bad_examples_2_example_beauty =>
      'name_bad_2_beauty';
  @override
  String
  get add_basic_details_product_name_help_bad_examples_2_example_pet_food =>
      'name_bad_2_pet_food';
  @override
  String
  get add_basic_details_product_name_help_bad_examples_2_example_product =>
      'name_bad_2_product';

  @override
  String get add_basic_details_brand_names_hint => 'brand_hint_food';
  @override
  String get add_basic_details_brand_names_hint_beauty => 'brand_hint_beauty';
  @override
  String get add_basic_details_brand_names_hint_pet_food =>
      'brand_hint_pet_food';
  @override
  String get add_basic_details_brand_names_hint_product => 'brand_hint_product';

  @override
  String get add_basic_details_product_brand_help_info3_item1_explanation =>
      'brand_info3_food';
  @override
  String
  get add_basic_details_product_brand_help_info3_item1_explanation_beauty =>
      'brand_info3_beauty';
  @override
  String
  get add_basic_details_product_brand_help_info3_item1_explanation_pet_food =>
      'brand_info3_pet_food';
  @override
  String
  get add_basic_details_product_brand_help_info3_item1_explanation_product =>
      'brand_info3_product';

  @override
  String get add_basic_details_product_brand_help_good_examples_1 =>
      'brand_good_1_food';
  @override
  String get add_basic_details_product_brand_help_good_examples_1_beauty =>
      'brand_good_1_beauty';
  @override
  String get add_basic_details_product_brand_help_good_examples_1_pet_food =>
      'brand_good_1_pet_food';
  @override
  String get add_basic_details_product_brand_help_good_examples_1_product =>
      'brand_good_1_product';

  @override
  String get add_basic_details_product_brand_help_good_examples_2 =>
      'brand_good_2_food';
  @override
  String get add_basic_details_product_brand_help_good_examples_2_beauty =>
      'brand_good_2_beauty';
  @override
  String get add_basic_details_product_brand_help_good_examples_2_pet_food =>
      'brand_good_2_pet_food';
  @override
  String get add_basic_details_product_brand_help_good_examples_2_product =>
      'brand_good_2_product';
}

void main() {
  group('ProductTypeExtension copy overrides', () {
    final _FakeAppLocalizations l10n = _FakeAppLocalizations();

    test('Food returns food help strings', () {
      const ProductType type = ProductType.food;
      expect(type.getProductNameHint(l10n), 'hint_food');
      expect(type.getProductNameHelpGoodExamples1(l10n), 'name_good_1_food');
      expect(type.getProductNameHelpGoodExamples2(l10n), 'name_good_2_food');
      expect(
        type.getProductNameHelpBadExamples1Example(l10n),
        'name_bad_1_food',
      );
      expect(
        type.getProductNameHelpBadExamples2Example(l10n),
        'name_bad_2_food',
      );
      expect(type.getBrandNameHint(l10n), 'brand_hint_food');
      expect(
        type.getBrandHelpInfo3Item1Explanation(l10n),
        'brand_info3_food',
      );
      expect(type.getBrandHelpGoodExamples1(l10n), 'brand_good_1_food');
      expect(type.getBrandHelpGoodExamples2(l10n), 'brand_good_2_food');
    });

    test('Beauty returns beauty help strings', () {
      const ProductType type = ProductType.beauty;
      expect(type.getProductNameHint(l10n), 'hint_beauty');
      expect(type.getProductNameHelpGoodExamples1(l10n), 'name_good_1_beauty');
      expect(type.getProductNameHelpGoodExamples2(l10n), 'name_good_2_beauty');
      expect(
        type.getProductNameHelpBadExamples1Example(l10n),
        'name_bad_1_beauty',
      );
      expect(
        type.getProductNameHelpBadExamples2Example(l10n),
        'name_bad_2_beauty',
      );
      expect(type.getBrandNameHint(l10n), 'brand_hint_beauty');
      expect(
        type.getBrandHelpInfo3Item1Explanation(l10n),
        'brand_info3_beauty',
      );
      expect(type.getBrandHelpGoodExamples1(l10n), 'brand_good_1_beauty');
      expect(type.getBrandHelpGoodExamples2(l10n), 'brand_good_2_beauty');
    });

    test('Pet food returns pet food help strings', () {
      const ProductType type = ProductType.petFood;
      expect(type.getProductNameHint(l10n), 'hint_pet_food');
      expect(
        type.getProductNameHelpGoodExamples1(l10n),
        'name_good_1_pet_food',
      );
      expect(
        type.getProductNameHelpGoodExamples2(l10n),
        'name_good_2_pet_food',
      );
      expect(
        type.getProductNameHelpBadExamples1Example(l10n),
        'name_bad_1_pet_food',
      );
      expect(
        type.getProductNameHelpBadExamples2Example(l10n),
        'name_bad_2_pet_food',
      );
      expect(type.getBrandNameHint(l10n), 'brand_hint_pet_food');
      expect(
        type.getBrandHelpInfo3Item1Explanation(l10n),
        'brand_info3_pet_food',
      );
      expect(type.getBrandHelpGoodExamples1(l10n), 'brand_good_1_pet_food');
      expect(type.getBrandHelpGoodExamples2(l10n), 'brand_good_2_pet_food');
    });

    test('Other products returns other product help strings', () {
      const ProductType type = ProductType.product;
      expect(type.getProductNameHint(l10n), 'hint_product');
      expect(
        type.getProductNameHelpGoodExamples1(l10n),
        'name_good_1_product',
      );
      expect(
        type.getProductNameHelpGoodExamples2(l10n),
        'name_good_2_product',
      );
      expect(
        type.getProductNameHelpBadExamples1Example(l10n),
        'name_bad_1_product',
      );
      expect(
        type.getProductNameHelpBadExamples2Example(l10n),
        'name_bad_2_product',
      );
      expect(type.getBrandNameHint(l10n), 'brand_hint_product');
      expect(
        type.getBrandHelpInfo3Item1Explanation(l10n),
        'brand_info3_product',
      );
      expect(type.getBrandHelpGoodExamples1(l10n), 'brand_good_1_product');
      expect(type.getBrandHelpGoodExamples2(l10n), 'brand_good_2_product');
    });

    test('SimpleInputPageBrandsHelper delegates getAddHint to ProductType', () {
      final SimpleInputPageBrandsHelper beautyHelper =
          SimpleInputPageBrandsHelper(productType: ProductType.beauty);
      expect(beautyHelper.getAddHint(l10n), 'brand_hint_beauty');

      final SimpleInputPageBrandsHelper defaultHelper =
          SimpleInputPageBrandsHelper();
      expect(defaultHelper.getAddHint(l10n), 'brand_hint_food');
    });
  });
}
