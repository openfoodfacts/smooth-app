import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/helpers/provider_helper.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/food_preferences/preferences_page_projects.dart';
import 'package:smooth_app/pages/guides/helpers/guides_extra.dart';
import 'package:smooth_app/pages/product/product_page/tabs/for_me/attributes/product_for_me_attributes.dart';
import 'package:smooth_app/pages/product/product_page/tabs/for_me/score/product_for_me_score.dart';
import 'package:smooth_app/pages/product/product_page/tabs/for_me/score/product_for_me_score_error.dart';
import 'package:smooth_app/pages/product/product_type_extensions.dart';
import 'package:smooth_app/themes/smooth_theme_colors.dart';

class ProductForMeTab extends StatelessWidget {
  const ProductForMeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ConsumerFilter<Product>(
      buildWhen: (Product? previousValue, Product currentValue) =>
          previousValue?.productType != currentValue.productType,
      builder: (BuildContext context, Product product, Widget? child) {
        if (product.productType != ProductType.food) {
          final AppLocalizations appLocalizations = AppLocalizations.of(
            context,
          );

          final Widget unsupportedScore = Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: LARGE_SPACE,
              vertical: MEDIUM_SPACE,
            ),
            child: ProductForMeCompatibilityError(
              label: appLocalizations
                  .product_page_for_me_compatibility_score_unsupported(
                    product.productType?.getLabel(appLocalizations) ??
                        appLocalizations.product_type_label_unknown,
                  ),
            ),
          );

          // No global score for cosmetics, pet food and other products, but
          // we can still show the personal choices, based on the preferences
          // of that product type.
          final PreferencesPageProjects? project =
              PreferencesPageProjects.fromProductType(product.productType);
          if (project != null) {
            final bool hasMandatoryViolation = _hasMandatoryPreferenceViolation(
              context,
              product,
            );
            return ListView(
              padding: EdgeInsets.zero,
              children: <Widget>[
                if (hasMandatoryViolation)
                  const _MandatoryPreferenceWarningBanner(),
                _ProductForMeProjectAttributes(project: project),
              ],
            );
          }

          return Align(
            alignment: AlignmentDirectional.topCenter,
            child: unsupportedScore,
          );
        }

        return ListView(
          padding: EdgeInsets.zero,
          children: const <Widget>[
            ProductForMeScore(),
            SizedBox(height: LARGE_SPACE),
            ProductForMeAttributes(),
          ],
        );
      },
    );
  }

  bool _hasMandatoryPreferenceViolation(BuildContext context, Product product) {
    final List<AttributeGroup>? attributeGroups = product.attributeGroups;
    if (attributeGroups == null || attributeGroups.isEmpty) {
      return false;
    }
    final ProductPreferences productPreferences = context
        .watch<ProductPreferences>();
    for (final AttributeGroup group in attributeGroups) {
      final List<Attribute>? attributes = group.attributes;
      if (attributes == null) {
        continue;
      }
      for (final Attribute attribute in attributes) {
        final String? id = attribute.id;
        if (id == null) {
          continue;
        }
        if (productPreferences.getImportanceIdForAttributeId(id) ==
                PreferenceImportance.ID_MANDATORY &&
            attribute.status == Attribute.STATUS_KNOWN &&
            attribute.match != null &&
            attribute.match! <= 50) {
          return true;
        }
      }
    }
    return false;
  }
}

class _MandatoryPreferenceWarningBanner extends StatelessWidget {
  const _MandatoryPreferenceWarningBanner();

  @override
  Widget build(BuildContext context) {
    final SmoothColorsThemeExtension theme = context
        .extension<SmoothColorsThemeExtension>();
    final AppLocalizations appLocalizations = AppLocalizations.of(context);

    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: LARGE_SPACE,
        vertical: MEDIUM_SPACE,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.errorBackground,
          borderRadius: ROUNDED_BORDER_RADIUS,
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.all(MEDIUM_SPACE),
          child: Row(
            spacing: MEDIUM_SPACE,
            children: <Widget>[
              Icon(Icons.warning_amber_rounded, color: theme.error),
              Expanded(
                child: Text(
                  appLocalizations
                      .product_page_for_me_mandatory_preference_warning,
                  style: TextStyle(
                    color: theme.error,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Personal choices for a product type with its own preferences, or a nudge
/// to set them if the user hasn't yet.
class _ProductForMeProjectAttributes extends StatelessWidget {
  const _ProductForMeProjectAttributes({required this.project});

  final PreferencesPageProjects project;

  @override
  Widget build(BuildContext context) {
    // Watched, so that the tab is refreshed when the user comes back from the
    // preferences page.
    final UserPreferences userPreferences = context.watch<UserPreferences>();
    if (userPreferences.arePreferencesSetForProject(project)) {
      return ProductForMeAttributes(project: project);
    }

    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    return Column(
      spacing: MEDIUM_SPACE,
      children: <Widget>[
        Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: VERY_LARGE_SPACE,
          ),
          child: Text(
            appLocalizations.myPreferences_not_configured_yet,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        GuidesProjectPreferences(project: project),
      ],
    );
  }
}
