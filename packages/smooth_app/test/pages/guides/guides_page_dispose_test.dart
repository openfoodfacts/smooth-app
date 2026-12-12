import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/pages/guides/helpers/guides_content.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/theme_provider.dart';

import '../../tests_utils/local_database_mock.dart';
import '../../tests_utils/mocks.dart';

void main() {
  testWidgets(
    'GuidesPage disposes its scroll controller once, even when it is read',
    (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues(mockSharedPreferences());
      final UserPreferences userPreferences =
          await UserPreferences.getUserPreferences();
      final ProductPreferences productPreferences = ProductPreferences(
        ProductPreferencesSelection(
          setImportance: userPreferences.setImportance,
          getImportance: userPreferences.getImportance,
          notify: () {},
        ),
      );
      await productPreferences.init(PlatformAssetBundle());
      await userPreferences.init(productPreferences);

      final ValueNotifier<bool> visible = ValueNotifier<bool>(true);
      addTearDown(visible.dispose);
      ScrollController? controller;

      await tester.pumpWidget(
        MockSmoothApp(
          userPreferences,
          UserManagementProvider(),
          productPreferences,
          ThemeProvider(userPreferences),
          TextContrastProvider(userPreferences),
          ColorProvider(userPreferences),
          ValueListenableBuilder<bool>(
            valueListenable: visible,
            builder: (_, bool value, _) => value
                ? GuidesPage(
                    pageName: 'test',
                    header: const SliverToBoxAdapter(child: Text('header')),
                    body: <Widget>[
                      // Reads the controller from the provider.
                      Builder(
                        builder: (BuildContext context) {
                          controller = context.read<ScrollController>();
                          return const SliverToBoxAdapter(
                            child: Text('body'),
                          );
                        },
                      ),
                    ],
                  )
                : EMPTY_WIDGET,
          ),
          localDatabase: MockLocalDatabase(),
        ),
      );
      await tester.pump();
      expect(controller, isNotNull);
      expect(ChangeNotifier.debugAssertNotDisposed(controller!), isTrue);

      // Closes the guide: the controller must be disposed, and only once.
      visible.value = false;
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(
        () => ChangeNotifier.debugAssertNotDisposed(controller!),
        throwsFlutterError,
      );
    },
  );
}
