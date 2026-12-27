import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/pages/food_preferences/preferences_page_projects.dart';
import 'package:smooth_app/pages/guides/helpers/guides_extra.dart';
import 'package:smooth_app/pages/product/product_page/tabs/for_me/attributes/product_for_me_attributes.dart';
import 'package:smooth_app/pages/product/product_page/tabs/for_me/product_for_me_tab.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/theme_provider.dart';

import '../../../../tests_utils/mocks.dart';

// cf. https://github.com/openfoodfacts/smooth-app/issues/8144
void main() {
  // `UserPreferences` is a singleton that keeps the first `SharedPreferences`
  // instance: mock the storage once, then remove the cosmetics preferences
  // before each test, through that same instance.
  setUpAll(() async {
    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    await UserPreferences.getUserPreferences();
  });

  setUp(() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    for (final String key in prefs.getKeys().toList()) {
      if (key.startsWith(
        'IMPORTANCE_AS_STRING${PreferencesPageProjects.beauty.projectKey}_',
      )) {
        await prefs.remove(key);
      }
    }
  });

  Future<UserPreferences> pumpTab(WidgetTester tester) async {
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
    final Product product = Product(barcode: '3600523614622')
      ..productType = ProductType.beauty;

    await tester.pumpWidget(
      MockSmoothApp(
        userPreferences,
        UserManagementProvider(),
        productPreferences,
        ThemeProvider(userPreferences),
        TextContrastProvider(userPreferences),
        ColorProvider(userPreferences),
        Scaffold(
          body: Provider<Product>.value(
            value: product,
            child: const ProductForMeTab(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return userPreferences;
  }

  testWidgets('nudge to set the preferences when none are set', (
    WidgetTester tester,
  ) async {
    await pumpTab(tester);

    expect(find.byType(GuidesProjectPreferences), findsOneWidget);
    expect(find.byType(ProductForMeAttributes), findsNothing);
  });

  testWidgets('personal choices once preferences are set', (
    WidgetTester tester,
  ) async {
    final UserPreferences userPreferences = await pumpTab(tester);

    await userPreferences.setImportanceForProject(
      'vegan',
      PreferenceImportance.ID_IMPORTANT,
      PreferencesPageProjects.beauty,
    );
    await tester.pumpAndSettle();

    expect(find.byType(GuidesProjectPreferences), findsNothing);
    expect(find.byType(ProductForMeAttributes), findsOneWidget);
  });
}
