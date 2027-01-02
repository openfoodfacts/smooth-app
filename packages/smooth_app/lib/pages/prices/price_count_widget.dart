import 'package:material_ui/material_ui.dart';

/// Price count helpers.
class PriceCountWidget {
  const PriceCountWidget._();

  static Color getForegroundColor(int count) => switch (count) {
    0 => Colors.red,
    1 => Colors.orange,
    _ => Colors.green,
  };
}
