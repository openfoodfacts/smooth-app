import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:matomo_tracker/matomo_tracker.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/generic_lib/svg_icon_chip.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_product_image.dart';
import 'package:smooth_app/helpers/attributes_card_helper.dart';
import 'package:smooth_app/helpers/product_cards_helper.dart';
import 'package:smooth_app/helpers/product_compatibility_helper.dart';
import 'package:smooth_app/helpers/product_nutrition_extension.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/product/nutrition_page/widgets/nutrition_container_helper.dart';
import 'package:smooth_app/pages/product/ordered_nutrients_cache.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/widgets/autosize_text.dart';
import 'package:smooth_app/widgets/smooth_app_bar.dart';
import 'package:smooth_app/widgets/smooth_scaffold.dart';

// cf. SummaryCard
const List<String> _ATTRIBUTE_GROUP_ORDER = <String>[
  AttributeGroup.ATTRIBUTE_GROUP_ALLERGENS,
  AttributeGroup.ATTRIBUTE_GROUP_INGREDIENT_ANALYSIS,
  AttributeGroup.ATTRIBUTE_GROUP_PROCESSING,
  AttributeGroup.ATTRIBUTE_GROUP_NUTRITIONAL_QUALITY,
  AttributeGroup.ATTRIBUTE_GROUP_LABELS,
  AttributeGroup.ATTRIBUTE_GROUP_ENVIRONMENT,
];

/// Test page about comparing 3 products. Work in progress.
class CompareProducts3Page extends StatefulWidget {
  const CompareProducts3Page({
    required this.products,
    required this.orderedNutrientsCache,
  });

  final List<Product> products;
  final OrderedNutrientsCache orderedNutrientsCache;

  @override
  State<CompareProducts3Page> createState() => _CompareProducts3PageState();
}

class _CompareProducts3PageState extends State<CompareProducts3Page>
    with TraceableClientMixin {
  @override
  String get actionName => 'Opened compare_products_page';

  final Set<String> _attributesToExcludeIfStatusIsUnknown = <String>{};

  static const List<String> _sortedImportances = <String>[
    PreferenceImportance.ID_MANDATORY,
    PreferenceImportance.ID_VERY_IMPORTANT,
    PreferenceImportance.ID_IMPORTANT,
  ];

  final List<NutritionContainerHelper> _nutritionContainers =
      <NutritionContainerHelper>[];

  @override
  void initState() {
    super.initState();
    for (final Product product in widget.products) {
      _nutritionContainers.add(
        NutritionContainerHelper(
          orderedNutrients: widget.orderedNutrientsCache.orderedNutrients,
          product: product,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    context.watch<LocalDatabase>();

    final ProductPreferences productPreferences = context
        .watch<ProductPreferences>();
    final List<List<Attribute>> scoreAttributesArray = <List<Attribute>>[];
    final Size screenSize = MediaQuery.sizeOf(context);
    final double columnWidth = widget.products.length <= 2
        ? (screenSize.width - 16.0 - 16.0 * (widget.products.length - 1)) /
              widget.products.length
        : (screenSize.width - 16.0) * 0.42;
    final double totalWidth =
        columnWidth * widget.products.length +
        16.0 * (widget.products.length - 1);
    final List<Widget> scoreWidgets = <Widget>[];
    for (final Product product in widget.products) {
      final MatchedProductV2 matchedProduct = MatchedProductV2(
        product,
        productPreferences,
      );
      final ProductCompatibilityHelper helper =
          ProductCompatibilityHelper.product(matchedProduct);
      scoreWidgets.add(
        SizedBox(
          width: columnWidth,
          child: Container(
            color: helper.getColor(context),
            child: Center(
              child: Text(
                matchedProduct.score.toInt().toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      );
    }

    final List<String> names = <String>[];
    final List<String> brands = <String>[];
    final List<String> quantities = <String>[];
    final List<Widget> pictures = <Widget>[];
    for (final Product product in widget.products) {
      names.add(getProductName(product, appLocalizations));
      brands.add(getProductBrands(product, appLocalizations));
      quantities.add(product.quantity ?? '');
      pictures.add(
        SizedBox(
          width: columnWidth,
          child: Center(
            child: SmoothMainProductImage(
              product: product,
              width: screenSize.width * 0.20,
              height: screenSize.width * 0.20,
            ),
          ),
        ),
      );
    }
    for (final Product product in widget.products) {
      final List<Attribute> tmp = <Attribute>[];
      for (final String importance in _sortedImportances) {
        final List<Attribute> attributes = getSortedAttributes(
          product,
          _ATTRIBUTE_GROUP_ORDER,
          _attributesToExcludeIfStatusIsUnknown,
          productPreferences,
          importance,
          excludeMainScoreAttributes: false,
        );
        tmp.addAll(attributes);
      }
      scoreAttributesArray.add(tmp);
    }

    final List<Widget> nutrientValues = <Widget>[];
    final NutritionContainerHelper backBone = _nutritionContainers.first;
    for (final OrderedNutrient orderedNutrient in backBone.allNutrients) {
      final Nutrient nutrient = _getNutrient(orderedNutrient);
      final List<NutritionValue?> values = <NutritionValue?>[];
      bool notNull = false;
      for (final NutritionContainerHelper nutritionContainer
          in _nutritionContainers) {
        final num? value = nutritionContainer.getValue(nutrient);
        if (value == null) {
          values.add(null);
        } else {
          values.add(
            NutritionValue(
              value: value,
              unit: nutritionContainer.getUnit(nutrient),
            ),
          );
          notNull = true;
        }
      }
      if (notNull) {
        nutrientValues.add(
          _getNutrientRow(
            values: values,
            // Translated name (e.g. "Saturated fat"), not the enum name.
            title: orderedNutrient.name ?? nutrient.name,
            columnWidth: columnWidth,
          ),
        );
      }
    }
    return SmoothScaffold(
      contentBehindStatusBar: true,
      spaceBehindStatusBar: false,
      statusBarBackgroundColor: SmoothScaffold.semiTranslucentStatusBar,
      appBar: SmoothAppBar(
        title: Text(
          appLocalizations.compare_products_count_title(widget.products.length),
        ),
      ),
      body: SingleChildScrollView(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.all(8.0),
          child: SizedBox(
            width: totalWidth,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Center(
                  child: Text(
                    appLocalizations.compare_products_compatibility_score,
                  ),
                ),
                _getWidgetRow(scoreWidgets),
                _getTextRow(names, columnWidth),
                const SizedBox(height: 8.0),
                _getTextRow(brands, columnWidth),
                const SizedBox(height: 8.0),
                _getTextRow(quantities, columnWidth),
                _getWidgetRow(pictures),
                const Divider(),
                for (int i = 0; i < scoreAttributesArray.first.length; i++)
                  _getAttributeRow(
                    attributesArray: scoreAttributesArray,
                    index: i,
                    products: widget.products,
                    columnWidth: columnWidth,
                  ),
                ...nutrientValues.map((Widget w) => w),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Row _getTextRow(List<String> texts, double columnWidth) =>
      _getWidgetRow(<Widget>[
        for (final String text in texts)
          SizedBox(width: columnWidth, child: Text(text)),
      ]);

  Row _getWidgetRow(List<Widget> widgets) {
    final List<Widget> children = <Widget>[];
    bool first = true;
    for (final Widget widget in widgets) {
      if (first) {
        first = false;
      } else {
        children.add(const VerticalDivider());
      }
      children.add(widget);
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
  }

  Nutrient? _getAttributeNutrient(String attributeId) {
    switch (attributeId) {
      case Attribute.ATTRIBUTE_LOW_FAT:
        return Nutrient.fat;
      case Attribute.ATTRIBUTE_LOW_SATURATED_FAT:
        return Nutrient.saturatedFat;
      case Attribute.ATTRIBUTE_LOW_SALT:
        return Nutrient.salt;
      case Attribute.ATTRIBUTE_LOW_SUGARS:
        return Nutrient.sugars;
    }
    return null;
  }

  Widget? _getChild(Attribute attribute, Product product) {
    final Nutrient? nutrient = _getAttributeNutrient(attribute.id!);
    if (nutrient != null) {
      final NutritionValue? value = product.getNutrientValue(
        nutrient,
        PerSize.oneHundredGrams,
      );
      if (value == null) {
        return null;
      }
      return Text(
        _formatValue(value),
        style: const TextStyle(fontWeight: FontWeight.w500),
      );
    }
    switch (attribute.id) {
      case Attribute.ATTRIBUTE_NOVA:
      case Attribute.ATTRIBUTE_NUTRISCORE:
      case Attribute.ATTRIBUTE_ECOSCORE:
        return SvgIconChip(attribute.iconUrl!, height: 30);
    }
    return null;
  }

  Widget _getAttributeRow({
    required List<List<Attribute>> attributesArray,
    required int index,
    required List<Product> products,
    required double columnWidth,
  }) {
    final List<Widget> children = <Widget>[];
    late String title;
    for (int i = 0; i < widget.products.length; i++) {
      final Attribute attribute = attributesArray[i][index];
      title = attribute.name!;
      final Product product = products[i];
      Widget? child = _getChild(attribute, product);
      child = SizedBox(
        width: columnWidth,
        child: Container(
          height: 36,
          color: getAttributeDisplayBackgroundColor(
            attribute,
            context.extension<SmoothColorsThemeExtension>(),
          ),
          child: child,
        ),
      );
      final bool first = children.isEmpty;
      if (!first) {
        children.add(const VerticalDivider());
      }
      children.add(child);
    }
    return Column(
      children: <Widget>[
        const Divider(),
        Padding(
          padding: const EdgeInsets.only(top: SMALL_SPACE),
          child: AutoSizeText('$title (?)', maxLines: 2),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: children,
        ),
      ],
    );
  }

  final NumberFormat _numberFormat = NutritionContainerHelper.getNumberFormat(
    ProductQuery.getLocaleString(),
  );

  String _formatValue(NutritionValue value) =>
      '${_numberFormat.format(value.value)} ${UnitHelper.unitToString(value.unit)}';

  Widget _getNutrientRow({
    required List<NutritionValue?> values,
    required String title,
    required double columnWidth,
  }) {
    final List<Widget> children = <Widget>[];
    for (final NutritionValue? value in values) {
      Widget? child = value == null
          ? null
          : Center(
              child: Text(
                _formatValue(value),
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            );
      child = SizedBox(width: columnWidth, height: 36, child: child);
      children.add(child);
    }
    return Column(
      children: <Widget>[
        const Divider(),
        Padding(
          padding: const EdgeInsets.only(top: SMALL_SPACE),
          child: AutoSizeText(title, maxLines: 2),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: children,
        ),
      ],
    );
  }

  Nutrient _getNutrient(OrderedNutrient orderedNutrient) {
    if (orderedNutrient.nutrient != null) {
      return orderedNutrient.nutrient!;
    }
    if (orderedNutrient.id == 'energy') {
      return Nutrient.energyKJ;
    }
    throw Exception('unknown nutrient for "${orderedNutrient.id}"');
  }
}
