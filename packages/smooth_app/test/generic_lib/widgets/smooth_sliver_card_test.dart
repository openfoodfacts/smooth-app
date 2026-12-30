import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_sliver_card.dart';
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/themes/theme_provider.dart';

import '../../tests_utils/mocks.dart';

void main() {
  testWidgets('A removed banner does not stay over the content', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    final ThemeProvider themeProvider = ThemeProvider(
      await UserPreferences.getUserPreferences(),
    );

    Future<void> pump({required bool banner}) async {
      await tester.pumpWidget(
        ChangeNotifierProvider<ThemeProvider>.value(
          value: themeProvider,
          child: MaterialApp(
            theme: ThemeData(
              extensions: <ThemeExtension<dynamic>>[
                SmoothColorsThemeExtension.defaultValues(true),
              ],
            ),
            home: Scaffold(
              body: CustomScrollView(
                slivers: <Widget>[
                  SliverCardWithRoundedHeader(
                    title: 'Title',
                    pinned: false,
                    banner: banner
                        ? const SizedBox(height: 100.0, child: Text('Banner'))
                        : null,
                    child: const Text('Content'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    await pump(banner: true);
    expect(find.text('Banner'), findsOneWidget);

    await pump(banner: false);
    expect(find.text('Banner'), findsNothing);
    expect(
      tester.getTopLeft(find.text('Content')).dy,
      greaterThanOrEqualTo(tester.getBottomLeft(find.text('Title')).dy),
    );
  });
}
