import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/helpers/app_localizations_delegates.dart';
import 'package:smooth_app/helpers/product_latest_language_helper.dart';
import 'package:smooth_app/pages/product/add_basic_details/add_basic_details_name.dart';
import 'package:smooth_app/pages/product/multilingual_helper.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/smooth_theme.dart';
import 'package:smooth_app/themes/theme_provider.dart';

import '../tests_utils/mocks.dart';

void main() {
  setUp(ProductLatestLanguageHelper.clear);

  group('ProductLatestLanguageHelper', () {
    test('stores and retrieves latest language per product barcode', () {
      expect(ProductLatestLanguageHelper.get('1234567890123'), isNull);

      ProductLatestLanguageHelper.set(
        '1234567890123',
        OpenFoodFactsLanguage.FRENCH,
      );
      expect(
        ProductLatestLanguageHelper.get('1234567890123'),
        OpenFoodFactsLanguage.FRENCH,
      );
      expect(ProductLatestLanguageHelper.get('9999999999999'), isNull);

      ProductLatestLanguageHelper.set(
        '1234567890123',
        OpenFoodFactsLanguage.SPANISH,
      );
      expect(
        ProductLatestLanguageHelper.get('1234567890123'),
        OpenFoodFactsLanguage.SPANISH,
      );
    });

    test('ignores null, empty barcode, or UNDEFINED language', () {
      ProductLatestLanguageHelper.set(null, OpenFoodFactsLanguage.FRENCH);
      ProductLatestLanguageHelper.set('', OpenFoodFactsLanguage.FRENCH);
      ProductLatestLanguageHelper.set(
        '1234567890123',
        OpenFoodFactsLanguage.UNDEFINED,
      );
      expect(ProductLatestLanguageHelper.get('1234567890123'), isNull);
    });
  });

  group('MultilingualHelper', () {
    test('selects preferredLanguage when provided', () {
      final TextEditingController controller = TextEditingController();
      addTearDown(controller.dispose);

      final MultilingualHelper helper = MultilingualHelper(
        controller: controller,
      );
      helper.init(
        multilingualTexts: <OpenFoodFactsLanguage, String>{
          OpenFoodFactsLanguage.ENGLISH: 'Muesli',
          OpenFoodFactsLanguage.FRENCH: 'Muesli français',
        },
        monolingualText: 'Muesli',
        productLanguage: OpenFoodFactsLanguage.ENGLISH,
        preferredLanguage: OpenFoodFactsLanguage.FRENCH,
      );

      expect(helper.getCurrentLanguage(), OpenFoodFactsLanguage.FRENCH);
      expect(controller.text, 'Muesli français');
      expect(helper.hasChanged(), isFalse);
    });

    test(
      'keeps hasChanged false when preferredLanguage has no existing text',
      () {
        final TextEditingController controller = TextEditingController();
        addTearDown(controller.dispose);

        final MultilingualHelper helper = MultilingualHelper(
          controller: controller,
        );
        helper.init(
          multilingualTexts: <OpenFoodFactsLanguage, String>{
            OpenFoodFactsLanguage.ENGLISH: 'Muesli',
          },
          monolingualText: 'Muesli',
          productLanguage: OpenFoodFactsLanguage.ENGLISH,
          preferredLanguage: OpenFoodFactsLanguage.FRENCH,
        );

        expect(helper.getCurrentLanguage(), OpenFoodFactsLanguage.FRENCH);
        expect(controller.text, isEmpty);
        expect(helper.hasChanged(), isFalse);

        controller.text = 'Muesli français';
        expect(helper.hasChanged(), isTrue);

        controller.text = '';
        expect(helper.hasChanged(), isFalse);
      },
    );
  });

  group('AddProductNameInputWidget', () {
    testWidgets('focuses newly added language field and caches language', (
      WidgetTester tester,
    ) async {
      SharedPreferences.setMockInitialValues(mockSharedPreferences());
      final UserPreferences userPreferences =
          await UserPreferences.getUserPreferences();
      final ThemeProvider themeProvider = ThemeProvider(userPreferences);
      final ColorProvider colorProvider = ColorProvider(userPreferences);
      final TextContrastProvider textContrastProvider = TextContrastProvider(
        userPreferences,
      );

      final Product product = Product(
        barcode: '1234567890123',
        lang: OpenFoodFactsLanguage.ENGLISH,
        productNameInLanguages: <OpenFoodFactsLanguage, String>{
          OpenFoodFactsLanguage.ENGLISH: 'Special Muesli',
        },
      );

      final ProductNameEditorProvider provider = ProductNameEditorProvider()
        ..loadLanguages(
          product: product,
          userLanguage: OpenFoodFactsLanguage.ENGLISH,
        );

      await tester.pumpWidget(
        MultiProvider(
          providers: <ChangeNotifierProvider<dynamic>>[
            ChangeNotifierProvider<UserPreferences>.value(
              value: userPreferences,
            ),
            ChangeNotifierProvider<ThemeProvider>.value(value: themeProvider),
            ChangeNotifierProvider<ProductNameEditorProvider>.value(
              value: provider,
            ),
          ],
          child: MaterialApp(
            localizationsDelegates: appLocalizationsDelegates,
            theme: SmoothTheme.getThemeData(
              Brightness.light,
              themeProvider,
              () => colorProvider,
              () => textContrastProvider,
            ),
            home: Scaffold(
              body: SingleChildScrollView(
                child: AddProductNameInputWidget(
                  product: product,
                  onShowImagePreview: (_, _) {},
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      // Focus the existing English field first.
      await tester.tap(find.byType(TextFormField).first);
      await tester.pump();
      expect(
        tester
            .widget<EditableText>(find.byType(EditableText).first)
            .controller
            .text,
        'Special Muesli',
      );

      // Add French language; focus should move to the newly added French field.
      provider.addLanguage(OpenFoodFactsLanguage.FRENCH);
      await tester.pump();
      await tester.pump();

      final List<EditableText> fields = tester
          .widgetList<EditableText>(find.byType(EditableText))
          .toList();
      expect(fields.length, 2);
      expect(fields[0].focusNode.hasFocus, isFalse);
      expect(fields[1].focusNode.hasFocus, isTrue);
      expect(
        ProductLatestLanguageHelper.get('1234567890123'),
        OpenFoodFactsLanguage.FRENCH,
      );
    });
  });
}
