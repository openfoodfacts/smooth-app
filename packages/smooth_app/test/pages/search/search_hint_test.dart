import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:rive/rive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/pages/search/search_hint.dart';
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:visibility_detector/visibility_detector.dart';

class _NoRiveFile implements FileLoader {
  @override
  Future<File> file() => Completer<File>().future;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  VisibilityDetectorController.instance.updateInterval = Duration.zero;

  testWidgets('SearchHint reserves height for wrapped multi-line text', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final UserPreferences userPreferences =
        await UserPreferences.getUserPreferences();
    final ThemeProvider themeProvider = ThemeProvider(userPreferences);

    const String longText =
        'Search for a product by name, brand, or barcode number to quickly '
        'explore nutrition grades, ingredients, and additives across many '
        'lines of text.';

    await tester.pumpWidget(
      MultiProvider(
        providers: <ChangeNotifierProvider<dynamic>>[
          ChangeNotifierProvider<ThemeProvider>.value(value: themeProvider),
        ],
        child: Provider<FileLoader>.value(
          value: _NoRiveFile(),
          child: MaterialApp(
            theme: ThemeData(
              extensions: <ThemeExtension<dynamic>>[
                SmoothColorsThemeExtension.defaultValues(true),
              ],
            ),
            home: const Scaffold(
              body: SizedBox(
                width: 240.0,
                child: SingleChildScrollView(child: SearchHint(text: longText)),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    final double hintHeight = tester.getSize(find.byType(SearchHint)).height;
    final double textBottom = tester.getBottomLeft(find.text(longText)).dy;
    final double hintBottom = tester.getBottomLeft(find.byType(SearchHint)).dy;

    expect(hintHeight, greaterThan(70.0));
    expect(hintBottom, greaterThanOrEqualTo(textBottom));
  });
}
