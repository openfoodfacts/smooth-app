import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/smooth_tabbar.dart';

import '../tests_utils/mocks.dart';

void main() {
  int taps = 0;
  late ThemeProvider themeProvider;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    themeProvider = ThemeProvider(await UserPreferences.getUserPreferences());
  });

  setUp(() => taps = 0);

  Widget wrap(int count, TextDirection textDirection) =>
      ChangeNotifierProvider<ThemeProvider>.value(
        value: themeProvider,
        child: MaterialApp(
          theme: ThemeData(
            extensions: <SmoothColorsThemeExtension>[
              SmoothColorsThemeExtension.defaultValues(true),
            ],
          ),
          home: Directionality(
            textDirection: textDirection,
            child: DefaultTabController(
              length: count,
              child: Scaffold(
                body: Builder(
                  builder: (BuildContext context) => SmoothTabBar<int>(
                    tabController: DefaultTabController.of(context),
                    items: List<SmoothTabBarItem<int>>.generate(
                      count,
                      (int i) =>
                          SmoothTabBarItem<int>(label: 'Tab $i', value: i),
                    ),
                    onTabChanged: (_) {},
                    endButton: InkWell(
                      onTap: () => taps++,
                      child: const Icon(Icons.settings),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );

  for (final TextDirection direction in TextDirection.values) {
    testWidgets('the button is after the last tab ($direction)', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(wrap(20, direction));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.settings), findsNothing);

      final double towardsEnd = direction == TextDirection.ltr ? -1 : 1;
      await tester.drag(find.byType(TabBar), Offset(towardsEnd * 5000, 0));
      await tester.pumpAndSettle();

      final Rect button = tester.getRect(find.byType(InkWell).last);
      final Rect lastTab = tester.getRect(find.text('Tab 19'));
      final Rect bar = tester.getRect(find.byType(TabBar));
      expect(button.overlaps(lastTab), isFalse);
      expect(
        direction == TextDirection.ltr ? button.right : button.left,
        direction == TextDirection.ltr ? bar.right : bar.left,
      );

      await tester.tap(find.byIcon(Icons.settings));
      expect(taps, 1);
    });
  }

  testWidgets('the button is visible at once when there are few tabs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(wrap(2, TextDirection.ltr));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.settings));
    expect(taps, 1);
  });
}
