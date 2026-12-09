import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/pages/product/nutrition_page/widgets/nutrition_container_helper.dart';

class NutrientEditorNotifier extends ValueNotifier<NutrientEditorState> {
  NutrientEditorNotifier(this._helper, this._nutrients, int index)
    : super(_getState(_helper, _nutrients, index)) {
    _helper.addListener(_refresh);
  }

  final NutritionContainerHelper _helper;
  final List<OrderedNutrient> _nutrients;

  void goTo(int index) => value = _getState(_helper, _nutrients, index);

  void setModifier(NutrientModifier? modifier) =>
      _helper.setModifier(value.nutrient, modifier);

  void setUnit(Unit unit) => _helper.setNutrientUnit(value.nutrient, unit);

  void _refresh() => goTo(value.index);

  @override
  void dispose() {
    _helper.removeListener(_refresh);
    super.dispose();
  }

  static NutrientEditorState _getState(
    NutritionContainerHelper helper,
    List<OrderedNutrient> nutrients,
    int index,
  ) {
    final OrderedNutrient orderedNutrient = nutrients[index];
    final Nutrient nutrient = NutritionContainerHelper.getNutrient(
      orderedNutrient,
    )!;
    final OrderedNutrient? previous = index > 0 ? nutrients[index - 1] : null;
    final OrderedNutrient? next = index < nutrients.length - 1
        ? nutrients[index + 1]
        : null;
    final NutrientModifier? modifier = helper.getModifier(nutrient);
    if (modifier == NutrientModifier.remove) {
      return NutrientEditorNotSpecified(
        index: index,
        orderedNutrient: orderedNutrient,
        nutrient: nutrient,
        previous: previous,
        next: next,
        unit: helper.getUnit(nutrient),
        units: helper.getUnits(nutrient),
      );
    }
    return NutrientEditorValue(
      index: index,
      orderedNutrient: orderedNutrient,
      nutrient: nutrient,
      previous: previous,
      next: next,
      unit: helper.getUnit(nutrient),
      units: helper.getUnits(nutrient),
      modifier: modifier,
    );
  }
}

sealed class NutrientEditorState {
  const NutrientEditorState({
    required this.index,
    required this.orderedNutrient,
    required this.nutrient,
    required this.previous,
    required this.next,
    required this.unit,
    required this.units,
  });

  final int index;
  final OrderedNutrient orderedNutrient;
  final Nutrient nutrient;
  final OrderedNutrient? previous;
  final OrderedNutrient? next;
  final Unit unit;
  final List<Unit> units;
}

class NutrientEditorValue extends NutrientEditorState {
  const NutrientEditorValue({
    required super.index,
    required super.orderedNutrient,
    required super.nutrient,
    required super.previous,
    required super.next,
    required super.unit,
    required super.units,
    required this.modifier,
  });

  /// None means "=".
  final NutrientModifier? modifier;
}

class NutrientEditorNotSpecified extends NutrientEditorState {
  const NutrientEditorNotSpecified({
    required super.index,
    required super.orderedNutrient,
    required super.nutrient,
    required super.previous,
    required super.next,
    required super.unit,
    required super.units,
  });
}
