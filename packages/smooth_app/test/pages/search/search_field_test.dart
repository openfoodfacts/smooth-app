import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/product/common/search_helper.dart';
import 'package:smooth_app/pages/search/search_field.dart';
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/themes/theme_provider.dart';

import '../../tests_utils/mocks.dart';

class _FakeSearchHelper extends SearchHelper {
  @override
  String get historyKey => 'test';

  @override
  String getHintText(AppLocalizations appLocalizations) => 'Search';

  @override
  String getHelpText(AppLocalizations appLocalizations) => '';

  @override
  void search(
    BuildContext context,
    String query, {
    required SearchQueryCallback searchQueryCallback,
  }) {}
}

void main() {
  Future<void> pumpSearchField(
    WidgetTester tester, {
    bool? enableSuggestions,
  }) async {
    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    final UserPreferences userPreferences =
        await UserPreferences.getUserPreferences();
    final ThemeProvider themeProvider = ThemeProvider(userPreferences);
    addTearDown(themeProvider.dispose);
    final SearchHelper searchHelper = _FakeSearchHelper();
    addTearDown(searchHelper.dispose);
    final TextEditingController controller = TextEditingController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MultiProvider(
        providers: <ChangeNotifierProvider<dynamic>>[
          ChangeNotifierProvider<ThemeProvider>.value(value: themeProvider),
          ChangeNotifierProvider<TextEditingController>.value(
            value: controller,
          ),
        ],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(
            extensions: <ThemeExtension<dynamic>>[
              SmoothColorsThemeExtension.defaultValues(true),
            ],
          ),
          home: Scaffold(
            body: enableSuggestions == null
                ? SearchField(searchHelper: searchHelper)
                : SearchField(
                    searchHelper: searchHelper,
                    enableSuggestions: enableSuggestions,
                  ),
          ),
        ),
      ),
    );
  }

  TextField textField(WidgetTester tester) =>
      tester.widget<TextField>(find.byType(TextField));

  testWidgets(
    'allows IME suggestions by default so Android does not use a '
    'privacy/secure keyboard',
    (WidgetTester tester) async {
      await pumpSearchField(tester);

      final TextField field = textField(tester);
      expect(field.enableSuggestions, isTrue);
      expect(field.autocorrect, isFalse);
    },
  );

  testWidgets('can still explicitly disable suggestions', (
    WidgetTester tester,
  ) async {
    await pumpSearchField(tester, enableSuggestions: false);

    expect(textField(tester).enableSuggestions, isFalse);
  });
}
