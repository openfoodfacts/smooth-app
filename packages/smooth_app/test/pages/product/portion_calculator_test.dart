import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/pages/product/portion_calculator.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/theme_provider.dart';

import '../../tests_utils/mocks.dart';

void main() {
  testWidgets(
    'PortionCalculator disposes its text controller',
    (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues(mockSharedPreferences());
      final UserPreferences userPreferences =
          await UserPreferences.getUserPreferences();
      late ProductPreferences productPreferences;
      productPreferences = ProductPreferences(
        ProductPreferencesSelection(
          setImportance: userPreferences.setImportance,
          getImportance: userPreferences.getImportance,
          notify: () => productPreferences.notifyListeners(),
        ),
      );
      final ValueNotifier<bool> visible = ValueNotifier<bool>(true);
      addTearDown(visible.dispose);

      await tester.pumpWidget(
        MockSmoothApp(
          userPreferences,
          UserManagementProvider(),
          productPreferences,
          ThemeProvider(userPreferences),
          TextContrastProvider(userPreferences),
          ColorProvider(userPreferences),
          Scaffold(
            body: ValueListenableBuilder<bool>(
              valueListenable: visible,
              builder: (_, bool value, _) => value
                  ? SingleChildScrollView(
                      child: PortionCalculator(Product(barcode: '123')),
                    )
                  : EMPTY_WIDGET,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final TextEditingController controller = tester
          .widget<TextField>(
            find.descendant(
              of: find.byType(PortionCalculator),
              matching: find.byType(TextField),
            ),
          )
          .controller!;
      expect(ChangeNotifier.debugAssertNotDisposed(controller), isTrue);

      // Removes the calculator: its controller must be disposed.
      visible.value = false;
      await tester.pumpAndSettle();
      expect(find.byType(PortionCalculator), findsNothing);
      expect(
        () => ChangeNotifier.debugAssertNotDisposed(controller),
        throwsFlutterError,
      );
    },
  );
}
