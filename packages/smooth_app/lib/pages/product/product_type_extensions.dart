import 'package:flutter/widgets.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;

extension ProductTypeExtension on ProductType {
  String getTitle(AppLocalizations appLocalizations) {
    return switch (this) {
      ProductType.food => appLocalizations.product_type_label_food,
      ProductType.beauty => appLocalizations.product_type_label_beauty,
      ProductType.petFood => appLocalizations.product_type_label_pet_food,
      ProductType.product => appLocalizations.product_type_label_product,
    };
  }

  String getSubtitle(AppLocalizations appLocalizations) {
    return switch (this) {
      ProductType.food => appLocalizations.product_type_subtitle_food,
      ProductType.beauty => appLocalizations.product_type_subtitle_beauty,
      ProductType.petFood => appLocalizations.product_type_subtitle_pet_food,
      ProductType.product => appLocalizations.product_type_subtitle_product,
    };
  }

  String getIllustration() {
    return switch (this) {
      ProductType.food => 'assets/misc/logo_off_half.svg.vec',
      ProductType.beauty => 'assets/misc/logo_obf_half.svg.vec',
      ProductType.petFood => 'assets/misc/logo_opff_half.svg.vec',
      ProductType.product => 'assets/misc/logo_opf_half.svg.vec',
    };
  }

  Widget getIcon() {
    return switch (this) {
      ProductType.food => const icons.Logo.openFoodFacts(),
      ProductType.beauty => const icons.Logo.openBeautyFacts(),
      ProductType.petFood => const icons.Logo.openPetFoodFacts(),
      ProductType.product => const icons.Logo.openProductsFacts(),
    };
  }

  String getDomain() => switch (this) {
    ProductType.food => 'openfoodfacts',
    ProductType.beauty => 'openbeautyfacts',
    ProductType.petFood => 'openpetfoodfacts',
    ProductType.product => 'openproductsfacts',
  };

  String getLabel(AppLocalizations appLocalizations) => switch (this) {
    ProductType.food => appLocalizations.product_type_label_food,
    ProductType.beauty => appLocalizations.product_type_label_beauty,
    ProductType.petFood => appLocalizations.product_type_label_pet_food,
    ProductType.product => appLocalizations.product_type_label_product,
  };

  String getRoadToScoreLabel(AppLocalizations appLocalizations) =>
      switch (this) {
        ProductType.food => appLocalizations.hey_incomplete_product_message,
        ProductType.beauty =>
          appLocalizations.hey_incomplete_product_message_beauty,
        ProductType.petFood =>
          appLocalizations.hey_incomplete_product_message_pet_food,
        ProductType.product =>
          appLocalizations.hey_incomplete_product_message_product,
      };

  String getShareProductLabel(
    AppLocalizations appLocalizations,
    String url,
  ) => switch (this) {
    ProductType.food => appLocalizations.share_product_text(url),
    ProductType.beauty => appLocalizations.share_product_text_beauty(url),
    ProductType.petFood => appLocalizations.share_product_text_pet_food(url),
    ProductType.product => appLocalizations.share_product_text_product(url),
  };

  String getProductNameHint(AppLocalizations appLocalizations) =>
      switch (this) {
        ProductType.food =>
          appLocalizations.add_basic_details_product_name_hint,
        ProductType.beauty =>
          appLocalizations.add_basic_details_product_name_hint_beauty,
        ProductType.petFood =>
          appLocalizations.add_basic_details_product_name_hint_pet_food,
        ProductType.product =>
          appLocalizations.add_basic_details_product_name_hint_product,
      };

  String getProductNameHelpGoodExamples1(AppLocalizations appLocalizations) =>
      switch (this) {
        ProductType.food =>
          appLocalizations.add_basic_details_product_name_help_good_examples_1,
        ProductType.beauty =>
          appLocalizations
              .add_basic_details_product_name_help_good_examples_1_beauty,
        ProductType.petFood =>
          appLocalizations
              .add_basic_details_product_name_help_good_examples_1_pet_food,
        ProductType.product =>
          appLocalizations
              .add_basic_details_product_name_help_good_examples_1_product,
      };

  String getProductNameHelpGoodExamples2(AppLocalizations appLocalizations) =>
      switch (this) {
        ProductType.food =>
          appLocalizations.add_basic_details_product_name_help_good_examples_2,
        ProductType.beauty =>
          appLocalizations
              .add_basic_details_product_name_help_good_examples_2_beauty,
        ProductType.petFood =>
          appLocalizations
              .add_basic_details_product_name_help_good_examples_2_pet_food,
        ProductType.product =>
          appLocalizations
              .add_basic_details_product_name_help_good_examples_2_product,
      };

  String getProductNameHelpBadExamples1Example(
    AppLocalizations appLocalizations,
  ) => switch (this) {
    ProductType.food =>
      appLocalizations
          .add_basic_details_product_name_help_bad_examples_1_example,
    ProductType.beauty =>
      appLocalizations
          .add_basic_details_product_name_help_bad_examples_1_example_beauty,
    ProductType.petFood =>
      appLocalizations
          .add_basic_details_product_name_help_bad_examples_1_example_pet_food,
    ProductType.product =>
      appLocalizations
          .add_basic_details_product_name_help_bad_examples_1_example_product,
  };

  String getProductNameHelpBadExamples2Example(
    AppLocalizations appLocalizations,
  ) => switch (this) {
    ProductType.food =>
      appLocalizations
          .add_basic_details_product_name_help_bad_examples_2_example,
    ProductType.beauty =>
      appLocalizations
          .add_basic_details_product_name_help_bad_examples_2_example_beauty,
    ProductType.petFood =>
      appLocalizations
          .add_basic_details_product_name_help_bad_examples_2_example_pet_food,
    ProductType.product =>
      appLocalizations
          .add_basic_details_product_name_help_bad_examples_2_example_product,
  };

  String getBrandNameHint(AppLocalizations appLocalizations) => switch (this) {
    ProductType.food => appLocalizations.add_basic_details_brand_names_hint,
    ProductType.beauty =>
      appLocalizations.add_basic_details_brand_names_hint_beauty,
    ProductType.petFood =>
      appLocalizations.add_basic_details_brand_names_hint_pet_food,
    ProductType.product =>
      appLocalizations.add_basic_details_brand_names_hint_product,
  };

  String getBrandHelpInfo3Item1Explanation(
    AppLocalizations appLocalizations,
  ) => switch (this) {
    ProductType.food =>
      appLocalizations
          .add_basic_details_product_brand_help_info3_item1_explanation,
    ProductType.beauty =>
      appLocalizations
          .add_basic_details_product_brand_help_info3_item1_explanation_beauty,
    ProductType.petFood =>
      appLocalizations
          .add_basic_details_product_brand_help_info3_item1_explanation_pet_food,
    ProductType.product =>
      appLocalizations
          .add_basic_details_product_brand_help_info3_item1_explanation_product,
  };

  String getBrandHelpGoodExamples1(AppLocalizations appLocalizations) =>
      switch (this) {
        ProductType.food =>
          appLocalizations.add_basic_details_product_brand_help_good_examples_1,
        ProductType.beauty =>
          appLocalizations
              .add_basic_details_product_brand_help_good_examples_1_beauty,
        ProductType.petFood =>
          appLocalizations
              .add_basic_details_product_brand_help_good_examples_1_pet_food,
        ProductType.product =>
          appLocalizations
              .add_basic_details_product_brand_help_good_examples_1_product,
      };

  String getBrandHelpGoodExamples2(AppLocalizations appLocalizations) =>
      switch (this) {
        ProductType.food =>
          appLocalizations.add_basic_details_product_brand_help_good_examples_2,
        ProductType.beauty =>
          appLocalizations
              .add_basic_details_product_brand_help_good_examples_2_beauty,
        ProductType.petFood =>
          appLocalizations
              .add_basic_details_product_brand_help_good_examples_2_pet_food,
        ProductType.product =>
          appLocalizations
              .add_basic_details_product_brand_help_good_examples_2_product,
      };
}
