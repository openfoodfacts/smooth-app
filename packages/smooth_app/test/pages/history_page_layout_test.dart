import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/database/dao_product_list.dart';
import 'package:smooth_app/pages/history_page.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/theme_provider.dart';

import '../tests_utils/goldens.dart';
import '../tests_utils/local_database_mock.dart';
import '../tests_utils/mocks.dart';

void main() {
  late Directory directory;
  late MockLocalDatabase localDatabase;
  late DaoProductList dao;

  setUpAll(() async {
    final FontLoader openSans = FontLoader('OpenSans');

    for (final String weight in <String>[
      'Regular',
      'Medium',
      'SemiBold',
      'Bold',
    ]) {
      openSans.addFont(
        rootBundle.load('assets/fonts/OpenSans-$weight.ttf'),
      );
    }

    await openSans.load();

    final FontLoader smoothIcons = FontLoader('SmoothIcons')
      ..addFont(rootBundle.load('assets/fonts/SmoothIcons.ttf'));

    await smoothIcons.load();

    final String flutterRoot = Platform.environment['FLUTTER_ROOT']!;

    final File iconFont = File(
      '$flutterRoot/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    );

    final ByteData iconFontData = iconFont
        .readAsBytesSync()
        .buffer
        .asByteData();

    await (FontLoader(
      'MaterialIcons',
    )..addFont(Future<ByteData>.value(iconFontData))).load();
  });

  setUp(() async {
    directory = await Directory.systemTemp.createTemp(
      'history_page_golden_test_',
    );

    Hive.init(directory.path);

    localDatabase = MockLocalDatabase();
    dao = DaoProductList(localDatabase);
    dao.registerAdapter();
    await dao.init();
  });

  tearDown(() async {
    await Hive.close();
    Hive.resetAdapters();
    await directory.delete(recursive: true);
  });

  group('HistoryPage looks as expected', () {
    for (final String theme in <String>['Light', 'Dark', 'AMOLED']) {
      testWidgets(theme, (WidgetTester tester) async {
        SharedPreferences.setMockInitialValues(mockSharedPreferences());

        final UserPreferences userPreferences =
            await UserPreferences.getUserPreferences();
        userPreferences.setTheme(theme);

        late ProductPreferences productPreferences;

        productPreferences = ProductPreferences(
          ProductPreferencesSelection(
            setImportance: userPreferences.setImportance,
            getImportance: userPreferences.getImportance,
            notify: () => productPreferences.notifyListeners(),
          ),
        );

        await productPreferences.init(PlatformAssetBundle());
        await userPreferences.init(productPreferences);

        final ThemeProvider themeProvider = ThemeProvider(userPreferences);
        final ColorProvider colorProvider = ColorProvider(userPreferences);
        final TextContrastProvider textContrastProvider = TextContrastProvider(
          userPreferences,
        );

        await tester.pumpWidget(
          MockSmoothApp(
            userPreferences,
            UserManagementProvider(),
            productPreferences,
            themeProvider,
            textContrastProvider,
            colorProvider,
            const HistoryPage(),
            localDatabase: localDatabase,
          ),
        );

        await tester.pumpAndSettle();

        await expectGoldenMatches(
          find.byType(HistoryPage),
          'history_page-${theme.toLowerCase()}.png',
        );

        expect(tester, meetsGuideline(textContrastGuideline));
        expect(tester, meetsGuideline(labeledTapTargetGuideline));
      });
    }
  });
}
