import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/generic_lib/duration_constants.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/product/nutrition_page/nutrition_page.dart';
import 'package:smooth_app/pages/product/nutrition_page/widgets/nutrition_container_helper.dart';
import 'package:smooth_app/pages/product/owner_field_info.dart';
import 'package:smooth_app/pages/text_field_helper.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/widgets/smooth_explanation_banner.dart';

class NutrientRow extends StatefulWidget {
  const NutrientRow({
    required this.nutritionContainer,
    required this.orderedNutrient,
    required this.position,
    required this.highlighted,
    required this.onEdit,
  });

  final NutritionContainerHelper nutritionContainer;
  final OrderedNutrient orderedNutrient;
  final int position;
  final bool highlighted;
  final VoidCallback onEdit;

  @override
  State<NutrientRow> createState() => _NutrientRowState();
}

class _NutrientRowState extends State<NutrientRow>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Animation<Color?>? _colorAnimation;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(
            duration: SmoothAnimationsDuration.medium,
            vsync: this,
          )
          ..addListener(() => setState(() {}))
          ..addStatusListener((AnimationStatus status) {
            if (status == AnimationStatus.completed) {
              _colorAnimation = null;
            }
          });
  }

  @override
  void didUpdateWidget(covariant NutrientRow oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.highlighted != widget.highlighted && widget.highlighted) {
      _colorAnimation = ColorTween(
        begin: _getColor(context.extension<SmoothColorsThemeExtension>()),
        end: context.extension<SmoothColorsThemeExtension>().secondaryLight,
      ).animate(_controller);
      _controller.repeat(count: 4, reverse: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    final SmoothColorsThemeExtension extension = context
        .extension<SmoothColorsThemeExtension>();
    final TextEditingControllerWithHistory controller = context
        .watch<TextEditingControllerWithHistory>();
    final Product product = context.watch<Product>();
    final Nutrient nutrient = getNutrient(widget.orderedNutrient);
    final NutritionContainerHelper helper = widget.nutritionContainer;

    final bool ownerFieldVisible =
        !controller.isDifferentFromInitialValue &&
        helper.isFromManufacturer(nutrient) &&
        product.getOwnerFieldTimestamp(OwnerField.nutrient(nutrient)) != null;

    final NutrientModifier? modifier = helper.getModifier(nutrient);
    final String text = controller.text.trim();
    final String value = modifier == NutrientModifier.remove
        ? NutrientModifier.remove.offTag
        : text.isEmpty
        ? ''
        : <String>[
            if (modifier != null) modifier.offTag,
            text,
            if (text != 'traces')
              getNutrientUnitLabel(helper.getUnit(nutrient)),
          ].join(' ');

    return ColoredBox(
      color: _colorAnimation?.value ?? _getColor(extension),
      child: InkWell(
        onTap: widget.onEdit,
        child: Padding(
          padding: const EdgeInsetsDirectional.only(
            start: MEDIUM_SPACE,
            end: VERY_SMALL_SPACE,
          ),
          child: Column(
            children: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      widget.orderedNutrient.name!,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15.0,
                      ),
                    ),
                  ),
                  const SizedBox(width: SMALL_SPACE),
                  Text(value),
                  if (ownerFieldVisible)
                    IconButton(
                      onPressed: () => showOwnerFieldInfoInModalSheet(context),
                      icon: const OwnerFieldIcon(),
                    ),
                  IconButton(
                    onPressed: widget.onEdit,
                    tooltip: appLocalizations.edit,
                    icon: const icons.Edit(),
                  ),
                ],
              ),
              NutritionExtractedValueChip(
                nutrient: nutrient,
                controller: controller,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getColor(SmoothColorsThemeExtension extension) =>
      widget.position.isEven ? extension.cellEven : extension.cellOdd;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class NutritionExtractedValueChip extends StatelessWidget {
  const NutritionExtractedValueChip({
    required this.nutrient,
    required this.controller,
    this.useLabel,
    this.margin = const EdgeInsetsDirectional.only(bottom: SMALL_SPACE),
  });

  final Nutrient nutrient;
  final TextEditingControllerWithHistory controller;

  /// Label of the "use" button; an add icon without it.
  final String? useLabel;
  final EdgeInsetsGeometry margin;

  @override
  Widget build(BuildContext context) {
    final NutritionContainerHelper helper = context
        .watch<NutritionContainerHelper>();
    final NumberFormat numberFormat = context.watch<NumberFormat>();
    final String? value = helper.getExtractedValue(nutrient, numberFormat);
    if (value == null ||
        !helper.isExtractedValueNew(nutrient, controller.text, numberFormat)) {
      return EMPTY_WIDGET;
    }
    final SmoothColorsThemeExtension extension = context
        .extension<SmoothColorsThemeExtension>();
    final Unit? unit = helper.getExtractedUnit(nutrient);
    final NutrientModifier? modifier = helper.getExtractedModifier(nutrient);
    final String? label = useLabel;

    void use() {
      controller.text = value;
      helper.acceptExtraction(nutrient, context.read<Product>());
    }

    return Container(
      margin: margin,
      padding: const EdgeInsetsDirectional.only(start: MEDIUM_SPACE),
      decoration: BoxDecoration(
        color: extension.successBackground,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Row(
        children: <Widget>[
          ExcludeSemantics(
            child: icons.Sparkles(color: extension.success, size: 18.0),
          ),
          const SizedBox(width: SMALL_SPACE),
          Expanded(
            child: Text(
              <String>[
                if (modifier != null) modifier.offTag,
                value,
                if (unit != null) getNutrientUnitLabel(unit),
              ].join(' '),
              style: TextStyle(
                color: extension.success,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          if (label == null)
            Tooltip(
              message: AppLocalizations.of(
                context,
              ).edit_product_form_item_add_suggestion,
              child: IconButton(
                onPressed: use,
                icon: Icon(Icons.add_circle_rounded, color: extension.success),
              ),
            )
          else
            TextButton(
              onPressed: use,
              style: TextButton.styleFrom(foregroundColor: extension.success),
              child: Text(label),
            ),
        ],
      ),
    );
  }
}

class NutritionUseAllExtractedValuesButton extends StatelessWidget {
  const NutritionUseAllExtractedValuesButton();

  @override
  Widget build(BuildContext context) {
    final NutritionContainerHelper helper = context
        .watch<NutritionContainerHelper>();
    final NumberFormat numberFormat = context.watch<NumberFormat>();
    final Map<Nutrient, TextEditingControllerWithHistory> controllers = context
        .watch<Map<Nutrient, TextEditingControllerWithHistory>>();
    final SmoothColorsThemeExtension extension = context
        .extension<SmoothColorsThemeExtension>();

    return ListenableBuilder(
      listenable: Listenable.merge(controllers.values),
      builder: (BuildContext context, _) {
        final List<Nutrient> nutrients = controllers.keys
            .where(
              (Nutrient nutrient) => helper.isExtractedValueNew(
                nutrient,
                controllers[nutrient]!.text,
                numberFormat,
              ),
            )
            .toList();
        if (nutrients.isEmpty) {
          return EMPTY_WIDGET;
        }
        return Container(
          width: double.infinity,
          padding: const EdgeInsetsDirectional.only(
            start: MEDIUM_SPACE,
            end: VERY_SMALL_SPACE,
            top: SMALL_SPACE,
            bottom: SMALL_SPACE,
          ),
          child: TextButton.icon(
            onPressed: () {
              for (final Nutrient nutrient in nutrients) {
                controllers[nutrient]!.text = helper.getExtractedValue(
                  nutrient,
                  numberFormat,
                )!;
                helper.acceptExtraction(nutrient, context.read<Product>());
              }
            },
            style: TextButton.styleFrom(
              foregroundColor: extension.success,
              backgroundColor: extension.successBackground,
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: MEDIUM_SPACE,
                vertical: SMALL_SPACE,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
            icon: icons.Sparkles(color: extension.success, size: 18.0),
            label: Text(
              AppLocalizations.of(
                context,
              ).nutrition_page_use_all_extracted_values,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        );
      },
    );
  }
}

const Map<Unit, String> _unitLabels = <Unit, String>{
  Unit.G: 'g',
  Unit.MILLI_G: 'mg',
  Unit.MICRO_G: 'mcg/µg',
  Unit.KJ: 'kJ',
  Unit.KCAL: 'kcal',
  Unit.PERCENT: '%',
};

String getNutrientUnitLabel(Unit unit) =>
    _unitLabels[unit] ?? UnitHelper.unitToString(unit)!;

class NutritionFactsEditorExplanation extends StatelessWidget {
  const NutritionFactsEditorExplanation({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);

    return ExplanationTitleIcon(
      title: appLocalizations
          .edit_product_form_item_nutrition_facts_explanation_title,
      child: Column(
        children: <Widget>[
          ExplanationTextContainer(
            title: appLocalizations
                .edit_product_form_item_nutrition_facts_explanation_info1_title,
            items: <ExplanationTextContainerContent>[
              ExplanationTextContainerContentText(
                text: appLocalizations
                    .edit_product_form_item_nutrition_facts_explanation_info1_content,
              ),
              ExplanationTextContainerContentItem(
                text: appLocalizations.nutrition_page_per_100g,
                padding: EdgeInsets.zero,
              ),
              ExplanationTextContainerContentItem(
                text: appLocalizations.nutrition_page_per_100g_100ml,
                padding: const EdgeInsetsDirectional.only(
                  bottom: VERY_SMALL_SPACE,
                ),
              ),
            ],
          ),
          ExplanationTextContainer(
            title: appLocalizations
                .edit_product_form_item_nutrition_facts_explanation_info2_title,
            items: <ExplanationTextContainerContent>[
              ExplanationTextContainerContentText(
                text: appLocalizations
                    .edit_product_form_item_nutrition_facts_explanation_info2_content,
              ),
            ],
          ),
          ExplanationTextContainer(
            title: appLocalizations
                .edit_product_form_item_nutrition_facts_explanation_info3_title,
            items: <ExplanationTextContainerContent>[
              ExplanationTextContainerContentText(
                text: appLocalizations
                    .edit_product_form_item_nutrition_facts_explanation_info3_content,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
