import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:intl/intl.dart' as intl;
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/helpers/image_field_extension.dart';
import 'package:smooth_app/helpers/text_input_formatters_helper.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/product/edit_product_image_viewer.dart';
import 'package:smooth_app/pages/product/nutrition_page/nutrient_editor_provider.dart';
import 'package:smooth_app/pages/product/nutrition_page/nutrition_page.dart';
import 'package:smooth_app/pages/product/nutrition_page/widgets/nutrition_container_helper.dart';
import 'package:smooth_app/pages/product/nutrition_page/widgets/nutrition_facts_editor.dart';
import 'package:smooth_app/pages/product/simple_input_number_field.dart';
import 'package:smooth_app/pages/text_field_helper.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/smooth_app_bar.dart';
import 'package:smooth_app/widgets/smooth_scaffold.dart';
import 'package:smooth_app/widgets/v2/smooth_buttons_bar.dart';

/// Opens the editor on [orderedNutrient].
Future<void> openNutrientEditor(
  BuildContext context,
  OrderedNutrient orderedNutrient, {
  required bool isLoggedInMandatory,
}) {
  final NutritionContainerHelper helper = context
      .read<NutritionContainerHelper>();
  final List<OrderedNutrient> nutrients = helper
      .getDisplayableNutrients()
      .toList();
  final List<SingleChildWidget> providers = <SingleChildWidget>[
    ChangeNotifierProvider<NutritionContainerHelper>.value(value: helper),
    Provider<Product>.value(value: context.read<Product>()),
    Provider<Map<Nutrient, TextEditingControllerWithHistory>>.value(
      value: context.read<Map<Nutrient, TextEditingControllerWithHistory>>(),
    ),
    Provider<intl.NumberFormat>.value(value: context.read<intl.NumberFormat>()),
  ];
  return Navigator.push<void>(
    context,
    MaterialPageRoute<void>(
      builder: (BuildContext context) => MultiProvider(
        providers: providers,
        child: NutrientEditorPage(
          nutrients: nutrients,
          index: nutrients.indexOf(orderedNutrient),
          isLoggedInMandatory: isLoggedInMandatory,
        ),
      ),
    ),
  );
}

class NutrientEditorPage extends StatefulWidget {
  const NutrientEditorPage({
    required this.nutrients,
    required this.index,
    required this.isLoggedInMandatory,
  });

  final List<OrderedNutrient> nutrients;
  final int index;
  final bool isLoggedInMandatory;

  @override
  State<NutrientEditorPage> createState() => _NutrientEditorPageState();
}

class _NutrientEditorPageState extends State<NutrientEditorPage> {
  late final NutrientEditorNotifier _notifier;
  final FocusNode _focusNode = FocusNode();
  bool _imageVisible = false;

  static const List<NutrientModifier?> _modifiers = <NutrientModifier?>[
    NutrientModifier.lessThan,
    NutrientModifier.maximum,
    NutrientModifier.approximately,
    null,
    NutrientModifier.minimum,
    NutrientModifier.greaterThan,
  ];

  @override
  void initState() {
    super.initState();
    _notifier = NutrientEditorNotifier(
      context.read<NutritionContainerHelper>(),
      widget.nutrients,
      widget.index,
    );
  }

  @override
  void dispose() {
    _notifier.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    final NutritionContainerHelper helper = context
        .read<NutritionContainerHelper>();
    final Map<Nutrient, TextEditingControllerWithHistory> controllers = context
        .read<Map<Nutrient, TextEditingControllerWithHistory>>();
    final intl.NumberFormat numberFormat = context.read<intl.NumberFormat>();

    return ValueListenableBuilder<NutrientEditorState>(
      valueListenable: _notifier,
      builder: (BuildContext context, NutrientEditorState state, _) {
        final TextEditingControllerWithHistory controller =
            controllers[state.nutrient]!;
        final NutrientModifier? modifier = switch (state) {
          NutrientEditorValue(modifier: final NutrientModifier? modifier) =>
            modifier,
          NutrientEditorNotSpecified() => NutrientModifier.remove,
        };
        final OrderedNutrient? previous = state.previous;
        final OrderedNutrient? next = state.next;

        void setModifier(NutrientModifier? newModifier) {
          if (newModifier == modifier) {
            return;
          }
          if (newModifier == NutrientModifier.remove) {
            controller.text = '';
          } else if (modifier == NutrientModifier.remove) {
            controller.text = controller.previousValue ?? '';
          }
          _notifier.setModifier(newModifier);
        }

        return SmoothScaffold(
          fixKeyboard: true,
          appBar: SmoothAppBar(
            centerTitle: false,
            title: Text(
              state.orderedNutrient.name!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            subTitle: Text(
              helper.perSize == PerSize.serving
                  ? appLocalizations.nutrition_page_per_serving
                  : appLocalizations.nutrition_page_per_100g_100ml,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            actions: <Widget>[
              if (!_imageVisible)
                IconButton(
                  icon: const icons.Picture.open(),
                  tooltip: ImageField.NUTRITION.getProductImageButtonText(
                    appLocalizations,
                  ),
                  onPressed: () => openNutritionImage(
                    context,
                    context.read<Product>(),
                    isLoggedInMandatory: widget.isLoggedInMandatory,
                    onToggle: () => setState(() => _imageVisible = true),
                  ),
                ),
            ],
          ),
          body: Column(
            children: <Widget>[
              EditProductImageViewer(
                imageField: ImageField.NUTRITION,
                language: ProductQuery.getLanguage(),
                visible: _imageVisible,
                onClose: () => setState(() => _imageVisible = false),
              ),
              Expanded(
                child: LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) =>
                      SingleChildScrollView(
                        padding: const EdgeInsetsDirectional.all(MEDIUM_SPACE),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            // A second column when the keyboard leaves no room.
                            ConstrainedBox(
                              constraints: BoxConstraints(
                                maxHeight: math.max(
                                  constraints.maxHeight - 2 * MEDIUM_SPACE,
                                  4 * _EditorChoice.extent,
                                ),
                              ),
                              child: Wrap(
                                direction: Axis.vertical,
                                runSpacing: VERY_SMALL_SPACE,
                                children: <Widget>[
                                  for (final NutrientModifier? item
                                      in _modifiers)
                                    _EditorChoice(
                                      selected: item == modifier,
                                      onPressed: () => setModifier(item),
                                      child: Text(item?.offTag ?? '='),
                                    ),
                                  _EditorChoice(
                                    selected:
                                        modifier == NutrientModifier.remove,
                                    semanticsLabel: appLocalizations
                                        .nutrition_page_not_on_packaging,
                                    onPressed: () =>
                                        setModifier(NutrientModifier.remove),
                                    child: const icons.Eye.invisible(),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: MEDIUM_SPACE),
                            Expanded(
                              child: ListenableBuilder(
                                listenable: controller,
                                builder: (BuildContext context, _) => Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: <Widget>[
                                    TextField(
                                      controller: controller,
                                      focusNode: _focusNode,
                                      autofocus: true,
                                      enabled: state is NutrientEditorValue,
                                      keyboardType:
                                          const TextInputType.numberWithOptions(
                                            decimal: true,
                                          ),
                                      textInputAction: next == null
                                          ? TextInputAction.done
                                          : TextInputAction.next,
                                      inputFormatters: <TextInputFormatter>[
                                        FilteringTextInputFormatter.allow(
                                          SimpleInputNumberField.getNumberRegExp(
                                            decimal: true,
                                          ),
                                        ),
                                        DecimalSeparatorRewriter(numberFormat),
                                      ],
                                      onSubmitted: (_) {
                                        if (next != null) {
                                          _notifier.goTo(state.index + 1);
                                          _focusNode.requestFocus();
                                        }
                                      },
                                      decoration: InputDecoration(
                                        labelText: state.orderedNutrient.name,
                                        errorText:
                                            NutritionContainerHelper.isValidValueText(
                                              controller.text,
                                              numberFormat,
                                            )
                                            ? null
                                            : appLocalizations
                                                  .nutrition_page_invalid_number,
                                      ),
                                    ),
                                    if (state is NutrientEditorValue)
                                      Padding(
                                        padding:
                                            const EdgeInsetsDirectional.only(
                                              top: SMALL_SPACE,
                                            ),
                                        child: NutritionExtractedValueChip(
                                          nutrient: state.nutrient,
                                          controller: controller,
                                          useLabel: appLocalizations
                                              .nutrition_page_use_extracted_value,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: MEDIUM_SPACE),
                            Column(
                              children: <Widget>[
                                for (final Unit unit in state.units)
                                  _EditorChoice(
                                    selected: unit == state.unit,
                                    onPressed: () => _notifier.setUnit(unit),
                                    child: Text(getNutrientUnitLabel(unit)),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                ),
              ),
            ],
          ),
          bottomNavigationBar: SmoothButtonsBar2(
            negativeButton: previous == null
                ? null
                : SmoothActionButton2(
                    text: previous.name!,
                    icon: Directionality.of(context) == TextDirection.rtl
                        ? const icons.Chevron.right()
                        : const icons.Chevron.left(),
                    iconFirst: true,
                    onPressed: () => _notifier.goTo(state.index - 1),
                  ),
            positiveButton: SmoothActionButton2(
              text: next?.name ?? appLocalizations.next_label,
              icon: icons.Chevron.horizontalDirectional(context),
              onPressed: next == null
                  ? null
                  : () => _notifier.goTo(state.index + 1),
            ),
          ),
        );
      },
    );
  }
}

class _EditorChoice extends StatelessWidget {
  const _EditorChoice({
    required this.selected,
    required this.onPressed,
    required this.child,
    this.semanticsLabel,
  });

  final bool selected;
  final VoidCallback onPressed;
  final Widget child;
  final String? semanticsLabel;

  static const double _minHeight = 48.0;
  static const double extent = _minHeight + VERY_SMALL_SPACE;

  @override
  Widget build(BuildContext context) {
    final SmoothColorsThemeExtension colors = context
        .extension<SmoothColorsThemeExtension>();
    final bool lightTheme = context.lightTheme();
    final Color dark = lightTheme ? colors.primaryBlack : colors.primaryLight;
    final Color light = lightTheme ? colors.primaryMedium : colors.primaryDark;

    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: VERY_SMALL_SPACE),
      child: TextButton(
        style: TextButton.styleFrom(
          minimumSize: const Size(56.0, _minHeight),
          backgroundColor: selected ? dark : light,
          foregroundColor: selected ? light : dark,
          shape: const RoundedRectangleBorder(
            borderRadius: CIRCULAR_BORDER_RADIUS,
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 17.0,
          ),
        ),
        onPressed: onPressed,
        child: Semantics(
          selected: selected,
          label: semanticsLabel,
          child: child,
        ),
      ),
    );
  }
}
