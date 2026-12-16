import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:smooth_app/cards/product_cards/smooth_product_image.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/generic_lib/svg_icon_chip.dart';
import 'package:smooth_app/generic_lib/widgets/picture_not_found.dart';
import 'package:smooth_app/helpers/attributes_card_helper.dart';
import 'package:smooth_app/helpers/product_cards_helper.dart';
import 'package:smooth_app/helpers/product_compatibility_helper.dart';
import 'package:smooth_app/helpers/ui_helpers.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/food_preferences/preferences_page_projects.dart';
import 'package:smooth_app/pages/navigator/app_navigator.dart';
import 'package:smooth_app/pages/product/product_type_extensions.dart';
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:vector_graphics/vector_graphics.dart';

class SmoothProductCardItemFound extends StatelessWidget {
  const SmoothProductCardItemFound({
    required this.product,
    required this.heroTag,
    this.backgroundColor,
    this.onLongPress,
    this.onTap,
  });

  final Product product;
  final String heroTag;
  static const double elevation = 4.0;
  final Color? backgroundColor;
  final VoidCallback? onLongPress;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    final ThemeData themeData = Theme.of(context);

    Widget child = Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: LARGE_SPACE,
        vertical: LARGE_SPACE,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const _SmoothProductItemPicture(),
                  const SizedBox(width: BALANCED_SPACE),
                  Expanded(
                    child: SizedBox(
                      height: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            getProductName(product, appLocalizations),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                            style: const TextStyle(
                              fontSize: 17.0,
                              fontWeight: FontWeight.w700,
                              height: 1.3,
                            ),
                          ),
                          const SizedBox(height: VERY_SMALL_SPACE),
                          Text(
                            getProductBrandsList(
                                  product,
                                  appLocalizations,
                                ).firstOrNull ??
                                appLocalizations.unknownBrand,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: themeData.textTheme.bodyMedium,
                          ),
                          if (product.quantity?.trim().isNotEmpty ?? false)
                            Text(
                              product.quantity!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: themeData.textTheme.bodyMedium,
                            ),
                          const Spacer(),
                          const _SmoothProductItemScores(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            _PreferenceMatchIndicators(product: product),
          ],
        ),
      ),
    );

    if (product.productType != ProductType.food) {
      child = Stack(
        children: <Widget>[
          const PositionedDirectional(
            bottom: 0.0,
            end: 0.0,
            child: _SmoothProductItemTypeIndicator(),
          ),
          child,
        ],
      );
    }

    return MultiProvider(
      providers: <SingleChildWidget>[
        Provider<Product>(create: (_) => product),
        Provider<String>.value(value: heroTag),
      ],
      child: InkWell(
        onTap:
            onTap ??
            () => AppNavigator.of(context).push(
              AppRoutes.PRODUCT(product.barcode!, heroTag: heroTag),
              extra: product,
            ),
        onLongPress: () => onLongPress?.call(),
        child: child,
      ),
    );
  }
}

class _SmoothProductItemPicture extends StatelessWidget {
  const _SmoothProductItemPicture();

  @override
  Widget build(BuildContext context) {
    final Product product = context.watch<Product>();
    final double size = MediaQuery.sizeOf(context).width * 0.25;
    final bool hasScore = product.productType == ProductType.food;
    final Color borderColor;
    final Widget? scoreWidget;

    if (hasScore) {
      final ProductPreferences productPreferences = context
          .watch<ProductPreferences>();

      final MatchedProductV2 matchedProduct = MatchedProductV2(
        product,
        productPreferences,
      );
      final ProductCompatibilityHelper helper =
          ProductCompatibilityHelper.product(matchedProduct);
      final String? score = helper.getFormattedScore();

      borderColor = helper.getColor(context);

      scoreWidget = SizedBox(
        width: size,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: helper.getColor(context),
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(08.0),
            ),
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.only(
              start: SMALL_SPACE,
              end: SMALL_SPACE,
              top: 6.0,
              bottom: 8.0,
            ),
            child: Text(
              score != null
                  ? '$score%'
                  : AppLocalizations.of(context).not_applicable_short,
              maxLines: 1,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14.5,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      );
    } else {
      scoreWidget = null;
      borderColor = context.extension<SmoothColorsThemeExtension>().greyNormal;
    }

    return Ink(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(09.0)),
        border: Border.all(color: borderColor, width: 1.0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          ?scoreWidget,
          ProductPicture.fromProduct(
            product: product,
            imageField: ImageField.FRONT,
            fallbackUrl: product.imageFrontUrl,
            allowAlternativeLanguage: true,
            size: Size(size, size - (scoreWidget != null ? 25.0 : 5.0)),
            borderRadius: BorderRadius.vertical(
              top: hasScore ? Radius.zero : const Radius.circular(08.0),
              bottom: const Radius.circular(08.0),
            ),
            noImageBuilder: (_) => const PictureNotFound(),
            blurFilter: false,
          ),
        ],
      ),
    );
  }
}

class _SmoothProductItemScores extends StatelessWidget {
  const _SmoothProductItemScores();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: BALANCED_SPACE,
      children: _getWidgets(context),
    );
  }

  List<Widget> _getWidgets(BuildContext context) {
    final Product product = context.watch<Product>();

    final UserPreferences userPreferences = context.watch<UserPreferences>();

    final List<String> excludedAttributeIds = userPreferences
        .getExcludedAttributeIds();

    final List<Attribute> attributes = getPopulatedAttributes(
      product,
      SCORE_ATTRIBUTE_IDS,
      excludedAttributeIds,
    );

    final List<Widget> scores = List<Widget>.generate(attributes.length, (
      int index,
    ) {
      final bool nutriScoreLogo =
          attributes[index].iconUrl?.contains(
            RegExp(r'.*/nutriscore-[a-z]-.*\.svg'),
          ) ==
          true;

      return Padding(
        padding: const EdgeInsetsDirectional.only(end: 1.0),
        child: SvgIconChip(
          attributes[index].iconUrl!,
          height: 39.0 - (nutriScoreLogo ? 1.0 : 0.0),
        ),
      );
    });
    return scores;
  }
}

class _SmoothProductItemTypeIndicator extends StatelessWidget {
  const _SmoothProductItemTypeIndicator();

  @override
  Widget build(BuildContext context) {
    final ProductType? productType = context.watch<Product>().productType;

    if (productType == null) {
      return EMPTY_WIDGET;
    }

    return SvgPicture(
      AssetBytesLoader(productType.getIllustration()),
      width: 50.0,
    );
  }
}

/// Builds the green and red rows underneath a product card, indicating personal compatibility.
/// It decides which attributes to show, finds their labels, determines their colors, and sorts them in their category based on their importance.
class _PreferenceMatchIndicators extends StatelessWidget {
  const _PreferenceMatchIndicators({required this.product});
  final Product product;
  @override
  Widget build(BuildContext context) {
    final ProductPreferences preferences = context.watch<ProductPreferences>();
    final UserPreferences userPreferences = context.watch<UserPreferences>();
    final PreferencesPageProjects? project =
        PreferencesPageProjects.fromProductType(product.productType);
    if (project == null) {
      return EMPTY_WIDGET;
    }
    if (project != PreferencesPageProjects.food) {
      return FutureBuilder<List<AttributeGroup>?>(
        future: project.getAttributeGroups(),
        builder:
            (
              BuildContext context,
              AsyncSnapshot<List<AttributeGroup>?> snapshot,
            ) => _buildIndicators(
              context,
              preferences,
              userPreferences,
              project,
              snapshot.data,
            ),
      );
    }

    return _buildIndicators(
      context,
      preferences,
      userPreferences,
      project,
      preferences.attributeGroups,
    );
  }

  Widget _buildIndicators(
    BuildContext context,
    ProductPreferences preferences,
    UserPreferences userPreferences,
    PreferencesPageProjects project,
    List<AttributeGroup>? definitionGroups,
  ) {
    final SmoothColorsThemeExtension theme = context
        .extension<SmoothColorsThemeExtension>();
    Map<String, List<Widget>> emptyGroups() => <String, List<Widget>>{
      PreferenceImportance.ID_MANDATORY: <Widget>[],
      PreferenceImportance.ID_VERY_IMPORTANT: <Widget>[],
      PreferenceImportance.ID_IMPORTANT: <Widget>[],
    };

    final Map<String, List<Widget>> negativeItems = emptyGroups();
    final Map<String, List<Widget>> positiveItems = emptyGroups();

    final Map<String, Attribute> preferenceAttributes = <String, Attribute>{};

    for (final AttributeGroup attributeDefinition
        in definitionGroups ?? <AttributeGroup>[]) {
      for (final Attribute attribute
          in attributeDefinition.attributes ?? <Attribute>[]) {
        final String? id = attribute.id;
        if (id != null) {
          preferenceAttributes[id] = attribute;
        }
      }
    }

    for (final AttributeGroup group
        in product.attributeGroups ?? <AttributeGroup>[]) {
      for (final Attribute attribute in group.attributes ?? <Attribute>[]) {
        final String? id = attribute.id;

        if (id == null) {
          continue;
        }

        final Attribute? preference = preferenceAttributes[id];
        final String label =
            preference?.settingName ??
            attribute.settingName ??
            preference?.name ??
            attribute.name ??
            '';

        if (label.isEmpty) {
          continue;
        }

        final String importance = project == PreferencesPageProjects.food
            ? preferences.getImportanceIdForAttributeId(id)
            : userPreferences.getImportanceForProject(id, project);

        if (importance != PreferenceImportance.ID_MANDATORY &&
            importance != PreferenceImportance.ID_VERY_IMPORTANT &&
            importance != PreferenceImportance.ID_IMPORTANT) {
          continue;
        }

        final AttributeEvaluation evaluation = getAttributeEvaluation(
          attribute,
        );

        final Color? color = switch (evaluation) {
          AttributeEvaluation.VERY_GOOD ||
          AttributeEvaluation.GOOD => theme.success,
          AttributeEvaluation.BAD ||
          AttributeEvaluation.VERY_BAD => theme.error,
          _ => null,
        };

        if (color == null) {
          continue;
        }

        final bool isNegative =
            evaluation == AttributeEvaluation.BAD ||
            evaluation == AttributeEvaluation.VERY_BAD;
        (isNegative ? negativeItems : positiveItems)[importance]!.add(
          Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(Icons.circle, size: 20, color: color),
              const SizedBox(width: VERY_SMALL_SPACE),
              Flexible(
                child: Text(
                  label,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        );
      }
    }

    final List<Widget> items = <Widget>[
      ...positiveItems.values.expand((List<Widget> group) => group),
      ...negativeItems.values.expand((List<Widget> group) => group),
    ];

    if (items.isEmpty) {
      return EMPTY_WIDGET;
    }

    return Padding(
      padding: const EdgeInsetsDirectional.only(top: SMALL_SPACE),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: SMALL_SPACE,
        children: items,
      ),
    );
  }
}
