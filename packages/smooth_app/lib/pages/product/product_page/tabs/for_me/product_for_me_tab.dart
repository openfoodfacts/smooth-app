import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/helpers/provider_helper.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/food_preferences/preferences_page_projects.dart';
import 'package:smooth_app/pages/guides/helpers/guides_extra.dart';
import 'package:smooth_app/pages/product/product_page/tabs/for_me/attributes/product_for_me_attributes.dart';
import 'package:smooth_app/pages/product/product_page/tabs/for_me/score/product_for_me_score.dart';
import 'package:smooth_app/pages/product/product_page/tabs/for_me/score/product_for_me_score_error.dart';
import 'package:smooth_app/pages/product/product_type_extensions.dart';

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
            return ListView(
              padding: EdgeInsets.zero,
              children: <Widget>[
                unsupportedScore,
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
