import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_back_button.dart';
import 'package:smooth_app/pages/product/common/search_empty_screen.dart';
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/themes/theme_provider.dart';

void main() {
  testWidgets(
    'SearchEmptyScreen sets a visible back button color on light app bar',
    (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final UserPreferences userPreferences =
          await UserPreferences.getUserPreferences();
      final ThemeProvider themeProvider = ThemeProvider(userPreferences);
      final ColorScheme lightScheme = ColorScheme.fromSeed(
        seedColor: Colors.brown,
        brightness: Brightness.light,
      );

      await tester.pumpWidget(
        ChangeNotifierProvider<ThemeProvider>.value(
          value: themeProvider,
          child: MaterialApp(
            theme: ThemeData(
              colorScheme: lightScheme,
              scaffoldBackgroundColor: Colors.white,
              appBarTheme: AppBarTheme(
                backgroundColor: lightScheme.surface,
                foregroundColor: lightScheme.onSurface,
              ),
              extensions: <ThemeExtension<dynamic>>[
                SmoothColorsThemeExtension.defaultValues(true),
              ],
            ),
            home: const SearchEmptyScreen(
              name: 'Flavoured bifidus yogurts',
              emptiness: Text('Empty'),
            ),
          ),
        ),
      );

      final AppBar appBar = tester.widget<AppBar>(find.byType(AppBar));
      final SmoothBackButton backButton = tester.widget<SmoothBackButton>(
        find.byType(SmoothBackButton),
      );

      expect(backButton.iconColor, isNotNull);
      expect(backButton.iconColor, equals(lightScheme.onSurface));
      expect(backButton.iconColor, isNot(equals(appBar.backgroundColor)));
    },
  );
}
