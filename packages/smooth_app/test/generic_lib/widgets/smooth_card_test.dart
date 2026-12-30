import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_card.dart';
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/themes/theme_provider.dart';

import '../../tests_utils/mocks.dart';

void main() {
  testWidgets('The banner and the trailing buttons of the header are exposed', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    final UserPreferences userPreferences =
        await UserPreferences.getUserPreferences();
    await tester.pumpWidget(
      ChangeNotifierProvider<ThemeProvider>.value(
        value: ThemeProvider(userPreferences),
        child: MaterialApp(
          theme: ThemeData(
            extensions: <ThemeExtension<dynamic>>[
              SmoothColorsThemeExtension.defaultValues(true),
            ],
          ),
          home: Scaffold(
            body: SmoothCardWithRoundedHeaderTop(
              title: 'Nutrition facts',
              titleBackgroundColor: Colors.black,
              banner: TextButton(
                onPressed: () {},
                child: const Text('Extract now'),
              ),
              trailing: IconButton(
                onPressed: () {},
                tooltip: 'Add a nutrient',
                icon: const Icon(Icons.add),
              ),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.bySemanticsLabel('Nutrition facts'), findsOneWidget);
    expect(find.bySemanticsLabel('Extract now'), findsOneWidget);
    expect(
      tester.getSemantics(find.byType(IconButton)),
      matchesSemantics(
        tooltip: 'Add a nutrient',
        isButton: true,
        hasTapAction: true,
        hasEnabledState: true,
        isEnabled: true,
        isFocusable: true,
        hasFocusAction: true,
      ),
    );
  });
}
